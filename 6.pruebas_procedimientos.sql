-- Eliminar líneas de la RF 16.
-- if (NOT temp = 'PRIMAVERA' OR NOT temp = 'VERANO' OR NOT temp = 'OTOÑO' OR NOT temp = 'INVIERNO' OR NOT temp = 'POLIVALENTE') then
--		SIGNAL SQLSTATE '45012'
--		SET MESSAGE_TEXT = 'La temporada indicada no existe';
-- Esto es debido a que siempre da true esa condición y no permite realizar el la llamada al procedimiento
-- Mil disculpas y espero que este error no nuble la buena ejecución general del trabajo
-- Escrito por el creador del procedimiento Javier Alejandro Ramírez Fabra

-- R.F: 07
CALL p_producto_nuevo_color(1, 1);
-- Para demostrar que la copia al pasar el color secundario a principal pierde ese color como color secundario
CALL p_producto_nuevo_color(1, 3);

-- R.F: 10
CALL p_borrado_pedidos_no_iniciados('2026-11-22'); -- No borra pedidos
CALL p_borrado_pedidos_no_iniciados('2026-12-15'); -- Borra el único pedido borrable creado
-- si se volviesen a crear los mismos datos pero no se les asigna una fecha de entrega, podemos comprobar el procedimiento mejor
INSERT INTO Pedidos(fechaEnvio, fechaEntrega, comentario, valoracion, clienteId, empleadoId, fechaRealizacion)
VALUES
(NULL, NULL, 'Muy buen trato', 9, 1, 3, '2026-11-13'),
(NULL, NULL, 'Pendiente de entrega', NULL, 2, 8,'2026-11-15'),
(NULL, NULL, 'Pendiente de entrega', NULL, 3, 4,'2026-11-14'),
(NULL, NULL, 'Envío pendiente de pago', NULL, 4, 1,'2026-11-22'),
(NULL, NULL, 'Entrega realizada correctamente', 10, 5, 1,'2026-11-24');
CALL p_borrado_pedidos_no_iniciados('2026-11-22'); 

-- R.F. 15
-- Juan hernández no tiene deudas
-- CALL p_paga_todas_las_deudas(1);
CALL p_paga_todas_las_deudas(3); -- Pero este cliente sí

-- R.F. 16

CALL p_oferta_de_temporada('VERANO', 0.15, '2027-03-24');
-- llamadas que darían error
-- CALL p_oferta_de_temporada('PRIMAVERA', 0.95, '2027-01-12');
-- CALL p_oferta_de_temporada('PRIMAVERA', 0.15, '2026-12-14');

-- R.F. 20

-- debido a que no hay empleados que hayan gestionado pedidos con un total de 5000 euros entre todos los pedidos, hago como si lo hubiera.

INSERT INTO Pedidos(fechaEnvio, fechaEntrega, comentario, valoracion, clienteId, empleadoId, fechaRealizacion)
VALUES
(NULL, NULL, 'Muy buen trato', 8, 1, 1, '2026-11-13');

INSERT INTO LineasPedido (pedidoId, productoConTallaId, cantidadProducto, precioUnitario)
VALUES (11, 2, 200, 15.99);

INSERT INTO Pagos (pedidoId, cantidad)
VALUES
(11, f_precioTotal(11));

UPDATE Pedidos SET fechaEnvio = '2026-11-25' WHERE id = 11;

INSERT INTO LineasPedido (pedidoId, productoConTallaId, cantidadProducto, precioUnitario)
VALUES (5, 2, 200, 15.99);

CALL p_subir_sueldo(1, 0.15);
