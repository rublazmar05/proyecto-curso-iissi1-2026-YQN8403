-- FUNCIONES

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

-- R.F.6: Disponibilidad visual de un producto (/disponibilidad)
DELIMITER //
CREATE OR REPLACE FUNCTION f_disponibilidad(prodId INT)
RETURNS VARCHAR(20)
	BEGIN
	DECLARE numStock INT;
	SELECT COALESCE(stock, 0) INTO numStock
	FROM Productos
	WHERE id = prodId;

	IF (numStock > 0) THEN
		RETURN 'DISPONIBLE';
	ELSE
		RETURN 'AGOTADO';
	END IF;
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
