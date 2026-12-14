INSERT INTO ComunidadesAutonomas (nombre)
VALUES
('Andalucía'),
('Madrid'),
('Cataluña'),
('Asturias'),
('Extremadura');

INSERT INTO Ciudades (nombre, comunidadAutonomaId)
VALUES
('Sevilla', (SELECT id FROM ComunidadesAutonomas WHERE nombre = 'Andalucía' LIMIT 1)),
('Málaga', (SELECT id FROM ComunidadesAutonomas WHERE nombre = 'Andalucía' LIMIT 1)),
('Cádiz', (SELECT id FROM ComunidadesAutonomas WHERE nombre = 'Andalucía' LIMIT 1)),
('Almería', (SELECT id FROM ComunidadesAutonomas WHERE nombre = 'Andalucía' LIMIT 1)),
('Madrid', (SELECT id FROM ComunidadesAutonomas WHERE nombre = 'Madrid' LIMIT 1)),
('Barcelona', (SELECT id FROM ComunidadesAutonomas WHERE nombre = 'Cataluña' LIMIT 1)),
('Lérida', (SELECT id FROM ComunidadesAutonomas WHERE nombre = 'Cataluña' LIMIT 1)),
('Oviedo', (SELECT id FROM ComunidadesAutonomas WHERE nombre = 'Asturias' LIMIT 1)),
('Gijón', (SELECT id FROM ComunidadesAutonomas WHERE nombre = 'Asturias' LIMIT 1)),
('Mérida', (SELECT id FROM ComunidadesAutonomas WHERE nombre = 'Extremadura' LIMIT 1));

INSERT INTO Locales (calle, tipo, ciudadId)
VALUES
('Calle Luis Montoto, nº122-128, Planta 3', 'COMERCIO', (SELECT id FROM Ciudades WHERE nombre = 'Sevilla' LIMIT 1)),
('Calle Emilio Hurtado, nº17', 'ALMACÉN', (SELECT id FROM Ciudades WHERE nombre = 'Málaga' LIMIT 1)),
('Calle Doctor Marañón, nº4', 'COMERCIO', (SELECT id FROM Ciudades WHERE nombre = 'Cádiz' LIMIT 1)),
('Avenida de Pablo Iglesias, nº48', 'COMERCIO', (SELECT id FROM Ciudades WHERE nombre = 'Almería' LIMIT 1)),
('Gran Vía, nº56', 'COMERCIO', (SELECT id FROM Ciudades WHERE nombre = 'Madrid' LIMIT 1)),
('Rambla de los Capuchinos, nº42', 'COMERCIO', (SELECT id FROM Ciudades WHERE nombre = 'Barcelona' LIMIT 1)),
('Polígon Industrial Camí dels Frares, Carrer J', 'ALMACÉN', (SELECT id FROM Ciudades WHERE nombre = 'Lérida' LIMIT 1)),
('Calle Posada Herrera, nº6', 'COMERCIO', (SELECT id FROM Ciudades WHERE nombre = 'Oviedo' LIMIT 1)),
('Calle W-5, nº17', 'ALMACÉN', (SELECT id FROM Ciudades WHERE nombre = 'Gijón' LIMIT 1)),
('Calle Miguel de Cervantes, nº14', 'COMERCIO', (SELECT id FROM Ciudades WHERE nombre = 'Mérida' LIMIT 1));


INSERT INTO Usuarios(email, contraseña, nombre, apellidos, telefono)
VALUES
('elsapogeneroso@gmail.com', 'Juan1308', 'Juan', 'Hernández', '376493180'),
('vicguerodkumafu@hotmail.com', 'Chi90dor_43', 'Víctor','Guerra', '376493197'),
('manolram@gmail.com', 'Manu_74', 'Manuel', 'Ramírez', '618573998'),
('lavigilante@gmail.com', 'Vickyvig', 'Victoria', 'Fernández', '668493540'),
('pabloperez@gmail.com', 'PabloPer_', 'Pablo', 'Pérez', '665748226'),
('palvilkumafu@hotmail.com', 'J1rafeit0r', 'Paloma', 'Vílchez', '396426485'),
('aleparkumafu@hotmail.com', '_4lel1rics_', 'Alejandro', 'Pardo', '454852575'),
('mariavazq@gmail.com', 'Mari_quilla95', 'María', 'Vázquez', '661283038'),
('alemankumafu@hotmail.com', 'M4nt3ca.', 'Alejandro', 'Manzana', '665123489'),
('cyntjuakumafu@hotmail.com', 'Cic1.ju4n', 'Cynthia', 'Juárez', '689542132'),
('maricampkumafu@hotmail.com', 'De_C4mp0s', 'María', 'Campos', '666852365'),
('ignamonkumafu@hotmail.com', 'T0p_Mont1', 'Ignacio', 'Montoro', '619543662'),
('damikumafu@hotmail.com', 'D4mi._54', 'Damián', 'Miranda', '663384505'),
('analeonkumafu@hotmail.com', 'Ana_L10n', 'Ana', 'León', '698563483'),
('carlopezkumafu@hotmail.com', 'C4rmEn.01', 'Carmen', 'López', '675235489'),
('manconkumafu@hotmail.com', 'Ch0nch1_', 'Manuel', 'Conchillo', '674649882'),
('pauamoreskumafu@hotmail.com', 'P4u_lov3', 'Pau', 'Amores', '659235967'),
('vicmonfer@gmail.com', '_V1cM0n', 'Victor', 'Mongil', '666320023');

INSERT INTO Clientes(usuarioId, direccionEnvio)
VALUES
(1, 'C. de Hernani, nº19, Madrid'),
(3, 'Carrer de Josep Torres, nº27, Barcelona'),
(4, 'Calle Marqués de Nervión, nº17, 6ºA, Sevilla'),
(5, 'Calle de las Maestras de la República, 13A, Oviedo'),
(8, 'Avenida Portugal, nº11, Cádiz'),
(18, 'Calle Adriano, nº30, Mérida');

INSERT INTO Empleados(fechaIncorporacion, usuarioId,localId, salario)
VALUES
('2020-10-02', 2, 1, 19800),
('2020-09-01', 6, 4, 20100),
('2022-08-15', 7, 5, 19000),
('2018-03-27', 9, 8, 22800),
('2020-10-02', 10, 2, 23500),
('2020-10-02', 11, 3, 20000),
('2020-10-02', 12, 5, 19500),
('2020-10-02', 13, 6, 20800),
('2020-10-02', 14, 7, 19350),
('2020-10-02', 15, 10, 19850),
('2020-10-02', 16, 9, 20360),
('2020-10-02', 17, 6, 22100);

INSERT INTO Pedidos(fechaEnvio, fechaEntrega, comentario, valoracion, clienteId, empleadoId, fechaRealizacion)
VALUES
(NULL, NULL, 'Muy buen trato', 9, 1, 3, '2026-11-13'),
(NULL, NULL, 'Pendiente de entrega', NULL, 2, 8,'2026-11-15'),
(NULL, NULL, 'Pendiente de entrega', NULL, 3, 4,'2026-11-14'),
(NULL, NULL, 'Envío pendiente de pago', NULL, 4, 1,'2026-11-22'),
(NULL, NULL, 'Entrega realizada correctamente', 10, 5, 1,'2026-11-24');

INSERT INTO Colores (nombre)
VALUES
('Rojo'),
('Blanco'),
('Verde'),
('Azul'),
('Negro'),
('Amarillo');

INSERT INTO Tallas(nombre, categoria)
VALUES
('XS', 'PRENDA'),
('S', 'PRENDA'),
('M', 'PRENDA'),
('L', 'PRENDA'),
('XL', 'PRENDA'),
('38', 'CALZADO'),
('39', 'CALZADO'),
('40', 'CALZADO'),
('41', 'CALZADO'),
('42', 'CALZADO'),
('43', 'CALZADO'),
('44', 'CALZADO'),
('PEQUEÑO', 'COMPLEMENTO'),
('ESTÁNDAR', 'COMPLEMENTO'),
('GRANDE', 'COMPLEMENTO');

INSERT INTO Productos (colorPrincipalId, nombre, descripcion, precio, temporada, categoria, valoracion)
VALUES
(2, 'Camisa Kumafu', 'Camiseta con el logo de Kumafu', 15.99,'VERANO','PRENDA', 8),
(4, 'Pantalón Kumafu', 'Pantalón con el logo de Kumafu', 21.99,'POLIVALENTE','PRENDA', 7),
(2, 'Chaqueta Kumafu', 'Chaqueta con el logo de Kumafu', 45.49,'OTOÑO','PRENDA', 9),
(2, 'Sudadera Kumafu', 'Sudadera con capucha y logo de Kumafu', 32.99,'OTOÑO','PRENDA', 9),
(3, 'Gorra Kumafu', 'Gorra ajustable con el logo bordado de Kumafu', 12.50,'POLIVALENTE','PRENDA', 8),
(1, 'Mochila Kumafu', 'Mochila urbana con varios compartimentos', 28.99,'POLIVALENTE','COMPLEMENTO', 9),
(2, 'Zapatillas Kumafu', 'Zapatillas deportivas de diseño exclusivo', 54.99,'POLIVALENTE','CALZADO', 9),
(2, 'Calcetines Kumafu', 'Pack de tres pares de calcetines Kumafu', 8.99,'INVIERNO','CALZADO', 7),
(3, 'Bufanda Kumafu', 'Bufanda de invierno con diseño Kumafu', 14.99,'INVIERNO','PRENDA', 8),
(1, 'Guantes Kumafu', 'Guantes cómodos para días de frío', 11.99,'INVIERNO','PRENDA', 7),
(2, 'Camiseta básica Kumafu', 'Camiseta básica de algodón', 13.99,'VERANO','PRENDA', 8),
(6, 'Pantalón deportivo Kumafu', 'Pantalón deportivo cómodo para uso diario', 26.99,'OTOÑO','PRENDA', 9),
(2, 'Chaleco Kumafu', 'Chaleco ligero con el logotipo de la marca', 35.99,'PRIMAVERA','PRENDA', 8),
(4, 'Abrigo Kumafu', 'Abrigo de invierno con diseño moderno', 69.99,'INVIERNO','PRENDA', 9),
(1, 'Bolso Kumafu', 'Bolso de uso diario con acabado elegante', 24.99,'POLIVALENTE','COMPLEMENTO', 8),
(5, 'Cinturón Kumafu', 'Cinturón ajustable con hebilla metálica', 16.99,'POLIVALENTE','PRENDA', 7),
(4, 'Polo Kumafu', 'Polo de manga corta con logo bordado', 19.99,'PRIMAVERA','PRENDA', 8),
(2, 'Pijama Kumafu', 'Conjunto de pijama cómodo con estampado Kumafu', 29.99,'INVIERNO','PRENDA', 9);

INSERT INTO ColoresSecundarios (productoId, colorId)
VALUES
(1, 5),(1, 3),
(2, 5),
(3, 3),(3, 4),
(4, 5),
(5, 6),
(6, 3),(6, 6),
(7, 4),(7, 5),
(9, 5),
(10, 5),(10, 2),
(12, 5),(12, 3),
(13, 5),(13, 6),
(14, 5),(14, 1),
(15, 6),
(17, 2),(17, 5),
(18, 3),(18, 1);

INSERT INTO ProductosConTalla (nombre, stock, productoId, tallaId)
VALUES
('Camisa Kumafu - S', 35, 1, 2),
('Camisa Kumafu - M', 85, 1, 3),
('Camisa Kumafu - L', 60, 1, 4),
('Camisa Kumafu - XL', 40, 1, 5),
('Pantalón Kumafu - M', 70, 2, 3),
('Pantalón Kumafu - L', 45, 2, 4),
('Chaqueta Kumafu - M', 52, 3, 3),
('Chaqueta Kumafu - L', 46, 3, 4),
('Chaqueta Kumafu - XL', 32, 3, 5),
('Sudadera Kumafu - L', 54, 4, 4),
('Sudadera Kumafu - XL', 66, 4, 5),
('Gorra Kumafu - M', 35, 5, 3),
('Mochila Kumafu - GRANDE', 20, 6, 15),
('Zapatillas Kumafu - 40', 55, 7, 8),
('Zapatillas Kumafu - 41', 27, 7, 9),
('Zapatillas Kumafu - 42', 13, 7, 10),
('Calcetines Kumafu - 41', 44, 8, 9),
('Calcetines Kumafu - 43', 32, 8, 11),
('Calcetines Kumafu - 44', 24, 8, 12),
('Camiseta básica Kumafu - XS', 56, 11, 1),
('Camiseta básica Kumafu - S', 82, 11, 2),
('Camiseta básica Kumafu - M', 47, 11, 3),
('Camiseta básica Kumafu - L', 22, 11, 4),
('Camiseta básica Kumafu - XL', 33, 11, 5),
('Pantalón deportivo Kumafu - M', 43, 12, 3),
('Pantalón deportivo Kumafu - L', 67, 12, 4),
('Pantalón deportivo Kumafu - XL', 30, 12, 5),
('Chaleco Kumafu - M', 54, 13, 3),
('Chaleco Kumafu - L', 66, 13, 4),
('Abrigo Kumafu - L', 32, 14, 4),
('Abrigo Kumafu - XL', 28, 14, 5),
('Bolso Kumafu - PEQUEÑO', 11, 15, 13),
('Bolso Kumafu - ESTÁNDAR', 9, 15, 14),
('Cinturón Kumafu - M', 19, 16, 3),
('Pijama Kumafu - L', 19, 16, 4),
('Polo Kumafu - M', 83, 17, 3),
('Polo Kumafu - L', 46, 17, 4),
('Polo Kumafu - XL', 21, 17, 5),
('Pijama Kumafu - S', 13, 18, 2),
('Pijama Kumafu - M', 19, 18, 3),
('Pijama Kumafu - L', 28, 18, 4);

INSERT INTO Ofertas(productoId, porcentajeDescuento, fechaInicio, fechaFin)
VALUES
(1, 0.10, '2026-11-01', '2026-12-31'),
(3, 0.15, '2026-11-01', '2026-12-31');

INSERT INTO LineasPedido (pedidoId, productoConTallaId, cantidadProducto, precioUnitario)
VALUES
(1, 3, 1, 15.99),
(1, 1, 2, 15.99),
(2, 12, 1, 12.50),
(2, 5, 24, 21.99),
(3, 6, 2, 21.99),
(3, 7, 12, 45.49),
(4, 30, 2, 69.99),
(4, 9, 1, 45.49),
(5, 33, 1, 24.99),
(5, 11, 1, 32.99);

INSERT INTO Pagos (pedidoId, cantidad)
VALUES
(1, f_precioTotal(1)),-- Paga el 100%
(2, ROUND(f_precioTotal(2) * 0.50, 2)), -- Paga el 50%
(3, ROUND(f_precioTotal(3) * 0.60, 2)), -- Paga el 60%
(5, f_precioTotal(5));-- Paga el 100% calculado automáticamente


-- El empleado registra el envío después de los pagos.
UPDATE Pedidos SET fechaEnvio = '2026-11-14' WHERE id = 1;
UPDATE Pedidos SET fechaEnvio = '2026-11-16' WHERE id = 2;
UPDATE Pedidos SET fechaEnvio = '2026-11-15' WHERE id = 3;
UPDATE Pedidos SET fechaEnvio = '2026-11-25' WHERE id = 5;

INSERT INTO Resenas(clienteId, localId, asunto, comentario, valoracion)
VALUES
(1, 1, 'Buen servicio','Buena atención al cliente', 9),
(2, 3, 'Mala experiencia','El servicio puede mejorar', 3);

INSERT INTO Devoluciones(pedidoId, fechaSolicitud, descripcion)
VALUES
(1, '2026-11-25', 'Producto defectuoso');

-- PRUEBAS DE TRIGGERS (tras el poblado inicial)
-- Ejecutar cada prueba por selección. Si el cliente SQL se detiene al dar el
-- error esperado, ejecutar ROLLBACK en la misma sesión antes de continuar.
/*
-- Disyunción (45009). El usuario 2 ya es empleado.
INSERT INTO Clientes (usuarioId, direccionEnvio) VALUES (2, 'Calle Mayor 1');

-- Disyunción (45009). El usuario 1 ya es cliente.
INSERT INTO Empleados (usuarioId, localId, fechaIncorporacion, salario)
VALUES (1, 1, '2026-11-01', 18000);

-- RN-001 (45000). 60 abrigos a 69,99 € superan los 4000 € de deuda.
INSERT INTO LineasPedido (pedidoId, productoConTallaId, cantidadProducto, precioUnitario)
VALUES (4, 31, 60, 69.99);

-- RN-002. Preparar cinco pedidos en camino para el empleado 2.
-- Ejecutar la preparación y después cada intento por separado antes del ROLLBACK.
START TRANSACTION;
INSERT INTO Pedidos (id, clienteId, empleadoId, fechaRealizacion) VALUES
(-1, 6, 2, '2026-11-01'), (-2, 6, 2, '2026-11-01'), (-3, 6, 2, '2026-11-01'),
(-4, 6, 2, '2026-11-01'), (-5, 6, 2, '2026-11-01');
INSERT INTO LineasPedido (pedidoId, productoConTallaId, cantidadProducto, precioUnitario)
VALUES (-1, 5, 1, 21.99), (-2, 5, 1, 21.99), (-3, 5, 1, 21.99),
       (-4, 5, 1, 21.99), (-5, 5, 1, 21.99);
INSERT INTO Pagos (pedidoId, cantidad)
VALUES (-1, 21.99), (-2, 21.99), (-3, 21.99), (-4, 21.99), (-5, 21.99);
UPDATE Pedidos SET fechaEnvio = '2026-11-02' WHERE id BETWEEN -5 AND -1;
SELECT f_pedidosEnCurso(2); -- Debe devolver 5.
-- Intento 1 (45001). Reasignar un pedido ya enviado al empleado 2.
UPDATE Pedidos SET empleadoId = 2 WHERE id = 2;
-- Intento 2 (45001). Insertar un sexto pedido enviado. También infringe RN-005.
INSERT INTO Pedidos (clienteId, empleadoId, fechaRealizacion, fechaEnvio)
VALUES (6, 2, '2026-11-01', '2026-11-02');
ROLLBACK;

-- RN-003 (45002). El pedido 4 se realizó el 22 de noviembre.
-- Solicitud anterior a la compra.
INSERT INTO Devoluciones (pedidoId, fechaSolicitud) VALUES (4, '2026-11-21');
-- Solicitud exactamente 30 días después.
INSERT INTO Devoluciones (pedidoId, fechaSolicitud) VALUES (1, '2028-12-22');

-- RN-004 (45003). Primer pago parcial de un pedido inferior a 500 €.
INSERT INTO Pagos (pedidoId, cantidad) VALUES (4, 10.00);

-- RN-004 (45003). El pedido 5 ya está pagado y se intenta pagar de nuevo.
INSERT INTO Pagos (pedidoId, cantidad) VALUES (5, f_precioTotal(5));

-- RN-005 (45004). Crear un pedido con fecha de envío.
INSERT INTO Pedidos (clienteId, empleadoId, fechaRealizacion, fechaEnvio)
VALUES (6, 4, '2026-11-01', '2026-11-02');

-- RN-005 (45004). Enviar el pedido 4 sin haber recibido ningún pago.
UPDATE Pedidos SET fechaEnvio = '2026-12-15' WHERE id = 4;

-- RN-006. El trigger corrige el precio incorrecto sin lanzar excepción.
START TRANSACTION;
INSERT INTO LineasPedido (pedidoId, productoConTallaId, cantidadProducto, precioUnitario)
VALUES (4, 5, 1, 999.00);
SELECT precioUnitario FROM LineasPedido WHERE pedidoId = 4 AND productoConTallaId = 5;
-- Resultado esperado: 14.39 (15.99 con un 10 % de descuento).
ROLLBACK;

-- RN-007 (45006). Asociar una camisa a una talla de calzado.
INSERT INTO ProductosConTalla (productoId, tallaId, nombre, stock)
VALUES (1, 10, 'Camisa Kumafu - 42', 1);

-- RN-008 (45007). El local 2 es un almacén.
INSERT INTO Resenas (clienteId, localId, asunto, comentario, valoracion)
VALUES (1, 2, 'Servicio', 'Buena atención', 8);

-- RN-009 (45008). El blanco ya es el color principal del producto 1.
INSERT INTO ColoresSecundarios (productoId, colorId) VALUES (1, 2);
*/
