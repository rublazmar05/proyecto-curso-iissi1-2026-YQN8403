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
('Calle Luis Montoto, nº122-128, Planta 3', 'comercio', (SELECT id FROM Ciudades WHERE nombre = 'Sevilla' LIMIT 1)),
('Calle Emilio Hurtado, nº17', 'almacén', (SELECT id FROM Ciudades WHERE nombre = 'Málaga' LIMIT 1)),
('Calle Doctor Marañón, nº4', 'comercio', (SELECT id FROM Ciudades WHERE nombre = 'Cádiz' LIMIT 1)),
('Avenida de Pablo Iglesias, nº48', 'comercio', (SELECT id FROM Ciudades WHERE nombre = 'Almería' LIMIT 1)),
('Gran Vía, nº56', 'comercio', (SELECT id FROM Ciudades WHERE nombre = 'Madrid' LIMIT 1)),
('Rambla de los Capuchinos, nº42', 'comercio', (SELECT id FROM Ciudades WHERE nombre = 'Barcelona' LIMIT 1)),
('Polígon Industrial Camí dels Frares, Carrer J', 'almacén', (SELECT id FROM Ciudades WHERE nombre = 'Lérida' LIMIT 1)),
('Calle Posada Herrera, nº6', 'comercio', (SELECT id FROM Ciudades WHERE nombre = 'Oviedo' LIMIT 1)),
('Calle W-5, nº17', 'almacén', (SELECT id FROM Ciudades WHERE nombre = 'Gijón' LIMIT 1)),
('Calle Miguel de Cervantes, nº14', 'comercio', (SELECT id FROM Ciudades WHERE nombre = 'Mérida' LIMIT 1));


INSERT INTO usuarios(email, contraseña, nombre, apellido, telefono)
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

INSERT INTO clientes(usuarioId, direccionEnvio)
VALUES
(1, 'C. de Hernani, nº19, Madrid'),
(3, 'Carrer de Josep Torres, nº27, Barcelona'),
(4, 'Calle Marqués de Nervión, nº17, 6ºA, Sevilla'),
(5, 'Calle de las Maestras de la República, 13A, Oviedo'),
(8, 'Avenida Portugal, nº11, Cádiz'),
(18, 'Calle Adriano, nº30, Mérida');

INSERT INTO empleados(fechaIncorporacion, usuarioId,localId, salario)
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

INSERT INTO TallasPrenda (nombre)
VALUES
('XS'),
('S'),
('M'),
('L'),
('XL');

INSERT INTO pedidos(fechaEnvio, fechaEntrega, direccionEntrega, comentario, valoracion, clienteId, empleadoId, localId, fechaRealizacion)
VALUES
(NULL, NULL, 'Avenida de Alfonso XIII, nº198', 'Muy buen trato', 9, 1, 3, 5,'2026-11-13'),
(NULL, NULL, 'Carrer de Sant Joan de Malta, nº72', 'Pendiente de entrega', NULL, 2, 8, 6,'2026-11-15'),
(NULL, NUll, 'Calle Ortega y Gasset, nº7, Oviedo', 'Pendiente de entrega', NULL, 3, 4, 8,'2026-11-14'),
(NULL, NULL, 'Avenida Los Teatinos nº7', 'Envío pendiente de pago', NULL, 4, 1, 1,'2026-11-22'),
(NULL, NULL, 'Calle Pagés del Corro nº98, 2ºA', 'Entrega realizada correctamente', 10, 5, 1, 1,'2026-11-24');

INSERT INTO colores (nombre)
VALUES
('Rojo'),
('Blanco'),
('Verde'),
('Azul'),
('Negro'),
('Amarillo');

INSERT INTO productos (colorId, nombre, descripcion, precio, stock, valoracion)
VALUES
(2, 'Camisa Kumafu', 'Camiseta con el logo de Kumafu', 15.99, 200, 8),
(4, 'Pantalón Kumafu', 'Pantalón con el logo de Kumafu', 21.99, 350, 7),
(2, 'Chaqueta Kumafu', 'Chaqueta con el logo de Kumafu', 45.49, 200, 9),
(2, 'Sudadera Kumafu', 'Sudadera con capucha y logo de Kumafu', 32.99, 150, 9),
(3, 'Gorra Kumafu', 'Gorra ajustable con el logo bordado de Kumafu', 12.50, 80, 8),
(1, 'Mochila Kumafu', 'Mochila urbana con varios compartimentos', 28.99, 45, 9),
(2, 'Zapatillas Kumafu', 'Zapatillas deportivas de diseño exclusivo', 54.99, 60, 9),
(2, 'Calcetines Kumafu', 'Pack de tres pares de calcetines Kumafu', 8.99, 90, 7),
(3, 'Bufanda Kumafu', 'Bufanda de invierno con diseño Kumafu', 14.99, 15, 8),
(1, 'Guantes Kumafu', 'Guantes cómodos para días de frío', 11.99, 25, 7),
(2, 'Camiseta básica Kumafu', 'Camiseta básica de algodón', 13.99, 400, 8),
(6, 'Pantalón deportivo Kumafu', 'Pantalón deportivo cómodo para uso diario', 26.99, 120, 9),
(2, 'Chaleco Kumafu', 'Chaleco ligero con el logotipo de la marca', 35.99, 90, 8),
(4, 'Abrigo Kumafu', 'Abrigo de invierno con diseño moderno', 69.99, 75, 9),
(1, 'Bolso Kumafu', 'Bolso de uso diario con acabado elegante', 24.99, 60, 8),
(5, 'Cinturón Kumafu', 'Cinturón ajustable con hebilla metálica', 16.99, 80, 7),
(4, 'Polo Kumafu', 'Polo de manga corta con logo bordado', 19.99, 50, 8),
(2, 'Pijama Kumafu', 'Conjunto de pijama cómodo con estampado Kumafu', 29.99, 60, 9);

INSERT INTO coloresSecundarios (productoId, colorId)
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
(16, 5),
(17, 4),(17, 2),(17, 5),
(18, 3),(18, 1);

INSERT INTO lineaspedido(pedidoId, productoId, cantidadProducto, precioUnitario)
VALUES
(1, 3, 1, 45.49),
(1, 1, 2, 15.99),
(2, 4, 1, 32.99),
(2, 5, 3, 12.50),
(3, 6, 2, 28.99),
(3, 7, 1, 54.99),
(4, 8, 2, 8.99),
(4, 9, 1, 14.99),
(5, 10, 1, 11.99),
(5, 11, 1, 13.99);

INSERT INTO Pagos (pedidoId, importe)
VALUES
(1, f_precioTotal(1)),-- Paga el 100%
(2, ROUND(f_precioTotal(2) * 0.50, 2)), -- Paga el 50% (cumple >= 40%)
(3, ROUND(f_precioTotal(3) * 0.60, 2)), -- Paga el 60% (cumple >= 40%)
(5, f_precioTotal(5));-- Paga el 100% calculado automáticamente

INSERT INTO Resenas(clienteId, localId, asunto, comentario, valoracion)
VALUES
(1, 1, 'Buen servicio','Buena atención al cliente', 9),
(2, 3, 'Mala experiencia','El servicio puede mejorar', 3);

INSERT INTO Devoluciones(pedidoId, fechaSolicitud, descripcion)
VALUES
(1, '2026-11-25', 'Producto defectuoso');

INSERT INTO Ofertas(productoId, descuento, fechaInicio, fechaFin)
VALUES
(1, 0.10, '2026-11-01', '2026-12-31'),
(3, 0.15, '2026-11-01', '2026-12-31');

