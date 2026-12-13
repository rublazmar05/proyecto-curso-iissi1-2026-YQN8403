-- FUNCIONES

-- R.F.1 / RN-001: Deuda acumulada de un cliente (/deuda)
DELIMITER //
CREATE OR REPLACE FUNCTION f_deuda(clId INT)
RETURNS DECIMAL(10, 2)
	BEGIN
	RETURN COALESCE((SELECT SUM(f_importePorPagar(Pedidos.id))
		FROM Pedidos
		WHERE Pedidos.clienteId = clId), 0);
	END;
//
DELIMITER ;

-- R.F.2: Precio total de un pedido (/precioTotal)
DELIMITER //
CREATE OR REPLACE FUNCTION f_precioTotal(pedId INT)
RETURNS DECIMAL(10, 2)
	BEGIN
	RETURN COALESCE((SELECT SUM(cantidadProducto * precioUnitario)
		FROM LineasPedido
		WHERE pedidoId = pedId), 0);
	END;
//
DELIMITER ;

-- R.F.3: Estado actual de un pedido (/estado)
DELIMITER //
CREATE OR REPLACE FUNCTION f_estadoPedido(pedId INT)
RETURNS VARCHAR(255)
	BEGIN
	DECLARE fEnvio DATE;
	DECLARE fEntrega DATE;
	DECLARE tieneDevolucion INT;
	DECLARE est VARCHAR(255);

	SELECT COUNT(*) INTO tieneDevolucion
	FROM Devoluciones
	WHERE pedidoId = pedId;

	SELECT fechaEnvio, fechaEntrega INTO fEnvio, fEntrega
	FROM Pedidos
	WHERE id = pedId;

	IF (tieneDevolucion > 0) THEN
		SET est = 'CANCELADO';
	ELSEIF (fEntrega IS NOT NULL) THEN
		SET est = 'ENTREGADO';
	ELSEIF (fEnvio IS NOT NULL) THEN
		SET est = 'EN_CAMINO';
	ELSE
		SET est = 'PROCESANDO_PEDIDO';
	END IF;

	RETURN est;
	END;
//
DELIMITER ;

-- Auxiliar (RN-005, R.F.4, R.F.17): Total pagado en un pedido
DELIMITER //
CREATE OR REPLACE FUNCTION f_totalPagado(pedId INT)
RETURNS DECIMAL(10, 2)
	BEGIN
	RETURN COALESCE((SELECT SUM(Pagos.cantidad)
		FROM Pagos
		WHERE Pagos.pedidoId = pedId), 0);
	END;
//
DELIMITER ;

-- R.F.4: Importe pendiente por pagar de un pedido (/importePorPagar)
DELIMITER //
CREATE OR REPLACE FUNCTION f_importePorPagar(pedId INT)
RETURNS DECIMAL(10, 2)
	BEGIN
	RETURN f_precioTotal(pedId) - f_totalPagado(pedId);
	END;
//
DELIMITER ;

-- R.F.4: Estado del pago de un pedido (/estadoPago)
DELIMITER //
CREATE OR REPLACE FUNCTION f_estadoPago(pedId INT)
RETURNS VARCHAR(255)
	BEGIN
	DECLARE pagado VARCHAR(255);
	SET pagado = 'PENDIENTE';
	IF (f_importePorPagar(pedId) <= 0) THEN
		SET pagado = 'COMPLETO';
	END IF;
	RETURN pagado;
	END;
//
DELIMITER ;

-- R.F.6: Disponibilidad visual de un producto (/disponibilidad)
DELIMITER //
CREATE OR REPLACE FUNCTION f_disponibilidad(prodId INT)
RETURNS VARCHAR(20)
	BEGIN
	DECLARE numStock INT;
	SELECT COALESCE(stock, 0) INTO numStock
	FROM ProductosConTalla
	WHERE productoId = prodId

	IF (numStock > 0) THEN
		RETURN 'DISPONIBLE';
	ELSE
		RETURN 'AGOTADO';
	END IF;
	END;
//
DELIMITER ;

-- R.F. 7

DELIMITER //
CREATE OR REPLACE PROCEDURE p_producto_nuevo_color(prodId INT,
	colId INT)
BEGIN
	-- producto que voy a clonar
	DECLARE producto ROW TYPE OF productos;
	SELECT * INTO producto
		FROM productos
		WHERE id = prodId;
	INSERT INTO productos (colorPrincipalId, nombre, descripcion, precio, temporada, categoria, valoracion)
	VALUES
	(colId,CONCAT(producto.nombre, ' ', (SELECT SUBSTRING(nombre, 1, 3) 
		FROM colores
		WHERE colId = id)), producto.descripcion, producto.precio, producto.temporada, producto.categoria, producto.valoracion);
	
	-- una vez clonado cambio la variable producto para que sea equivalente al nuevo valor insertado
	SET producto = (SELECT *
		FROM productos
		ORDER BY id DESC
		LIMIT 1);
		
	-- inserto los colores secundarios
	FOR colSec IN (SELECT *
		FROM coloresSecundarios
		WHERE productoId = prodId
		AND NOT colorId = colId) DO
			INSERT INTO coloressecundarios(productoId, colorId)
			VALUES (producto.id, colSec.colorId);
	END FOR;
	
	-- y todas sus tallas
	FOR ptalla IN (SELECT *
		FROM productoscontalla
		WHERE productoId = prodId) DO
			INSERT INTO productoscontalla(productoId, tallaId, nombre, stock)
			VALUES (producto.id, ptalla.tallaId, ptalla.nombre, 0);
	END FOR;
END;
//
DELIMITER ;

-- R.F 10

DELIMITER //
CREATE OR REPLACE PROCEDURE p_borrado_pedidos_no_iniciados(fecha DATE)
BEGIN
	FOR ped IN (SELECT *
		FROM pedidos
		WHERE f_importePorPagar(id) = f_precioTotal(id) AND
		fechaRealizacion < fecha) DO
			DELETE FROM pedidos
			WHERE id = ped.id;
	END FOR;
END;
//
DELIMITER ;

-- R.F.11, R.F.12, R.F.13: Valoración media de los pedidos gestionados por un empleado (/valoraciónMedia)
DELIMITER //
CREATE OR REPLACE FUNCTION f_valoracionMedia(empId INT)
RETURNS DECIMAL(4, 2)
	BEGIN
	RETURN COALESCE((SELECT ROUND(AVG(Pedidos.valoracion), 2)
		FROM Pedidos
		WHERE Pedidos.empleadoId = empId
		    AND Pedidos.valoracion IS NOT NULL), 0);
	END;
//
DELIMITER ;

-- R.F. 15

DELIMITER //
CREATE OR REPLACE PROCEDURE p_paga_todas_las_deudas(cliId INT)
BEGIN
	if (SELECT COUNT(f_estadoPago(pedidos.id)) FROM pedidos
		WHERE pedidos.clienteId = cliId AND f_estadoPago(pedidos.id) = 'PENDIENTE'
		GROUP BY pedidos.clienteId) IS NULL then
			SIGNAL SQLSTATE '45003'
			SET MESSAGE_TEXT = 'El cliente seleccionado no tiene deudas';
	END if;
	FOR ped IN (SELECT * FROM pedidos
		WHERE pedidos.clienteId = cliId AND f_estadoPago(pedidos.id) = 'PENDIENTE')
		DO
			INSERT INTO pagos (pedidoId, importe)
			VALUES (ped.id, f_importePorPagar(ped.id));
	END FOR;
END;
//
DELIMITER ;

-- R.F 16

DELIMITER //
CREATE OR REPLACE PROCEDURE p_oferta_de_temporada(temp VARCHAR(32), descuento DECIMAL(3,2), ffin DATE)
BEGIN
	if (descuento > 0.2) then
		SIGNAL SQLSTATE '45004'
		SET MESSAGE_TEXT = 'Descuento de temporada excesivamente alto';
	END if;
	FOR prod IN (SELECT *
		FROM productos
		WHERE temporada = temp) DO
			INSERT INTO Ofertas(productoId, porcentajeDescuento, fechaInicio, fechaFin)
			VALUES
			(prod.id, descuento, CURRENT_DATE, ffin);
	END FOR;
END;
//
DELIMITER ;

-- R.F. 20

DELIMITER //
CREATE OR REPLACE PROCEDURE p_subir_sueldo(empId INT, subida DECIMAL(4,2))
BEGIN
	if ((SELECT SUM(f_precioTotal(pedidos.id)) 
	FROM pedidos
	WHERE empleadoId = empId AND 
	TIMESTAMPDIFF(DAY, pedidos.fechaEnvio, CURRENT_DATE) <= 30) > 5000) then
		UPDATE empleados
		SET salario = salario * (100 + subida) / 100
		WHERE id = empId;
	ELSE 
		SIGNAL SQLSTATE '45004'
			SET MESSAGE_TEXT = 'El empleado no cumple los requisitos para una subida de sueldo';
	END if;
END;
//
DELIMITER ;

-- RN-002: Número de pedidos en curso gestionados por un empleado
DELIMITER //
CREATE OR REPLACE FUNCTION f_pedidosEnCurso(empId INT)
RETURNS INT
	BEGIN
	RETURN (SELECT COUNT(*)
		FROM Pedidos
		WHERE Pedidos.empleadoId = empId
		    AND f_estadoPedido(Pedidos.id) <> 'ENTREGADO');
	END;
//
DELIMITER ;

-- RN-006: Precio unitario de un producto aplicando oferta activa en una fecha dada
DELIMITER //
CREATE OR REPLACE FUNCTION f_precioConDescuento(prodId INT, fecha DATE)
RETURNS DECIMAL(10, 2)
	BEGIN
	DECLARE precioBase DECIMAL(10, 2);
	DECLARE descActivo DECIMAL(3, 2);

	SELECT precio INTO precioBase
	FROM Productos
	WHERE id = prodId;

	SET descActivo = COALESCE((SELECT descuento
		FROM Ofertas
		WHERE productoId = prodId
		    AND fechaInicio <= fecha
		    AND (fechaFin IS NULL OR fechaFin >= fecha)
		ORDER BY fechaInicio DESC
		LIMIT 1), 0);

	RETURN ROUND(precioBase * (1 - descActivo), 2);
	END;
//
DELIMITER ;

DELIMITER //
CREATE OR REPLACE TRIGGER t_asignarFechaEnvio40
AFTER INSERT ON Pagos FOR EACH ROW
BEGIN
    DECLARE v_precioTotal DECIMAL(10, 2);
    DECLARE v_totalPagado DECIMAL(10, 2);
    DECLARE v_fechaEnvio DATE;
    DECLARE v_fechaRealizacion DATE;

    SET v_precioTotal = f_precioTotal(NEW.pedidoId);
    SET v_totalPagado = f_totalPagado(NEW.pedidoId);

    SELECT fechaEnvio, fechaRealizacion
    INTO v_fechaEnvio, v_fechaRealizacion
    FROM Pedidos
    WHERE id = NEW.pedidoId;

    IF (v_fechaEnvio IS NULL AND v_precioTotal > 0 AND v_totalPagado >= 0.40 * v_precioTotal) THEN
        UPDATE Pedidos
        SET fechaEnvio = COALESCE(v_fechaRealizacion, CURDATE())
        WHERE id = NEW.pedidoId;
    END IF;
END //
DELIMITER ;
