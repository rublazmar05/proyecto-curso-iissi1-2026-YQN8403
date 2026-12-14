-- Disyunción entre Clientes y Empleados

DELIMITER //
CREATE OR REPLACE TRIGGER t_disyuncionCliente
BEFORE INSERT ON Clientes FOR EACH ROW
BEGIN
    IF EXISTS (SELECT 1 FROM Empleados
               WHERE usuarioId = NEW.usuarioId) THEN
        SIGNAL SQLSTATE '45009'
        SET MESSAGE_TEXT = 'Un empleado no puede ser cliente';
    END IF;
END //
DELIMITER ;

DELIMITER //
CREATE OR REPLACE TRIGGER t_disyuncionEmpleado
BEFORE INSERT ON Empleados FOR EACH ROW
BEGIN
    IF EXISTS (SELECT 1 FROM Clientes
               WHERE usuarioId = NEW.usuarioId) THEN
        SIGNAL SQLSTATE '45009'
        SET MESSAGE_TEXT = 'Un cliente no puede ser empleado';
    END IF;
END //
DELIMITER ;

-- RN 001

DELIMITER //
CREATE OR REPLACE TRIGGER t_limiteDeudaCliente
BEFORE INSERT ON lineaspedido FOR EACH ROW
	BEGIN
	
	DECLARE pedId INT;
	SET pedId = NEW.pedidoId;
		
	if (f_deuda((SELECT pedidos.clienteId
		FROM pedidos
		WHERE id = pedId))) + (NEW.precioUnitario * NEW.cantidadProducto) >= 4000 then
		SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT =
			'La deuda que tiene el cliente con Kumafu no puede ser superior a 4000 euros';
	END if;
END //
DELIMITER ;

-- RN 002

DELIMITER //
CREATE OR REPLACE TRIGGER t_limitePedidosEmpleadoInsert
BEFORE INSERT ON pedidos FOR EACH ROW
	BEGIN
	if (NEW.empleadoId IS NOT NULL AND NEW.fechaEnvio IS NOT NULL
		AND NEW.fechaEntrega IS NULL) then
		if (f_pedidosEnCurso(NEW.empleadoId) >= 5) then
			SIGNAL SQLSTATE '45001' SET MESSAGE_TEXT =
				'Un empleado no puede gestionar más de 5 pedidos en curso';
		END if;
	END if;
END //
DELIMITER ;

DELIMITER //
CREATE OR REPLACE TRIGGER t_limitePedidosEmpleadoUpdate
BEFORE UPDATE ON pedidos FOR EACH ROW
	BEGIN
	if (NEW.empleadoId IS NOT NULL AND NEW.fechaEnvio IS NOT NULL
		AND NEW.fechaEntrega IS NULL
		AND NOT EXISTS (SELECT 1 FROM Devoluciones WHERE pedidoId = OLD.id)
		AND (OLD.empleadoId IS NULL OR NEW.empleadoId <> OLD.empleadoId
			OR OLD.fechaEnvio IS NULL OR OLD.fechaEntrega IS NOT NULL)) then
		if (f_pedidosEnCurso(NEW.empleadoId) >= 5) then
			SIGNAL SQLSTATE '45001' SET MESSAGE_TEXT =
				'Un empleado no puede gestionar más de 5 pedidos en curso';
		END if;
	END if;
END //
DELIMITER ;

-- RN 003

DELIMITER //
CREATE OR REPLACE TRIGGER t_plazoDevolucion
BEFORE INSERT ON Devoluciones FOR EACH ROW
BEGIN
    DECLARE fechaPedido DATE;

    SELECT fechaRealizacion INTO fechaPedido
    FROM Pedidos
    WHERE id = NEW.pedidoId;

    IF (DATEDIFF(NEW.fechaSolicitud, fechaPedido) NOT BETWEEN 0 AND 29) THEN
        SIGNAL SQLSTATE '45002'
        SET MESSAGE_TEXT = 'La devolución debe solicitarse entre el día de la compra y los 29 días posteriores';
    END IF;
END //
DELIMITER ;

-- RN 004

DELIMITER //
CREATE OR REPLACE TRIGGER t_limitePagosMultiples
BEFORE INSERT ON Pagos FOR EACH ROW
BEGIN
    DECLARE precioTotal DECIMAL(10, 2);

    SET precioTotal = f_precioTotal(NEW.pedidoId);

    IF (precioTotal < 500 AND
        (NEW.cantidad <> precioTotal OR
         EXISTS (SELECT 1 FROM Pagos WHERE pedidoId = NEW.pedidoId))) THEN
        SIGNAL SQLSTATE '45003'
        SET MESSAGE_TEXT = 'Los pedidos inferiores a 500 euros deben abonarse en un único pago';
    END IF;
END //
DELIMITER ;

-- RN 005
DROP TRIGGER IF EXISTS t_asignarFechaEnvio40;

DELIMITER //
CREATE OR REPLACE TRIGGER t_pagoInicialEnvioInsert
BEFORE INSERT ON Pedidos FOR EACH ROW
BEGIN
    IF NEW.fechaEnvio IS NOT NULL THEN
        SIGNAL SQLSTATE '45004'
        SET MESSAGE_TEXT = 'No se puede crear un pedido con fecha de envío';
    END IF;
END //
DELIMITER ;

DELIMITER //
CREATE OR REPLACE TRIGGER t_pagoInicialEnvioUpdate
BEFORE UPDATE ON Pedidos FOR EACH ROW
BEGIN
    DECLARE precioTotal DECIMAL(10, 2);

    IF NEW.fechaEnvio IS NOT NULL AND
       (OLD.fechaEnvio IS NULL OR NEW.fechaEnvio <> OLD.fechaEnvio) THEN
        SET precioTotal = f_precioTotal(OLD.id);
        IF precioTotal = 0 OR f_totalPagado(OLD.id) < 0.40 * precioTotal THEN
            SIGNAL SQLSTATE '45004'
            SET MESSAGE_TEXT = 'Se debe pagar al menos el 40% del pedido antes de enviarlo';
        END IF;
    END IF;
END //
DELIMITER ;

-- RN 006

DELIMITER //
CREATE OR REPLACE TRIGGER t_precioUnitarioOferta
BEFORE INSERT ON LineasPedido FOR EACH ROW
PRECEDES t_limiteDeudaCliente
BEGIN
    DECLARE prodId INT;
    DECLARE fechaPedido DATE;

    SELECT productoId INTO prodId
    FROM ProductosConTalla
    WHERE id = NEW.productoConTallaId;

    SELECT fechaRealizacion INTO fechaPedido
    FROM Pedidos
    WHERE id = NEW.pedidoId;

    SET NEW.precioUnitario = f_precioConDescuento(prodId, fechaPedido);
END //
DELIMITER ;

-- RN 007

DELIMITER //
CREATE OR REPLACE TRIGGER t_tallaCategoriaProducto
BEFORE INSERT ON ProductosConTalla FOR EACH ROW
BEGIN
    DECLARE categoriaProducto VARCHAR(20);
    DECLARE categoriaTalla VARCHAR(20);

    SELECT categoria INTO categoriaProducto
    FROM Productos
    WHERE id = NEW.productoId;

    SELECT categoria INTO categoriaTalla
    FROM Tallas
    WHERE id = NEW.tallaId;

    IF (categoriaProducto <> categoriaTalla) THEN
        SIGNAL SQLSTATE '45006'
        SET MESSAGE_TEXT =
            'La categoría del producto debe coincidir con la categoría de la talla';
    END IF;
END //
DELIMITER ;

-- RN 008

DELIMITER //
CREATE OR REPLACE TRIGGER t_resenaSoloComercio
BEFORE INSERT ON Resenas FOR EACH ROW
BEGIN
    DECLARE tipoLocal VARCHAR(20);

    SELECT tipo INTO tipoLocal
    FROM Locales
    WHERE id = NEW.localId;

    IF (tipoLocal = 'ALMACÉN') THEN
        SIGNAL SQLSTATE '45007'
        SET MESSAGE_TEXT =
            'No se permiten reseñas sobre almacenes';
    END IF;
END //
DELIMITER ;

-- RN 009

DELIMITER //
CREATE OR REPLACE TRIGGER t_colorSecundarioDistinto
BEFORE INSERT ON ColoresSecundarios FOR EACH ROW
BEGIN
    DECLARE colorPrincipal INT;

    SELECT colorPrincipalId INTO colorPrincipal
    FROM Productos
    WHERE id = NEW.productoId;

    IF (colorPrincipal = NEW.colorId) THEN
        SIGNAL SQLSTATE '45008'
        SET MESSAGE_TEXT =
            'El color secundario no puede coincidir con el color principal';
    END IF;
END //
DELIMITER ;
