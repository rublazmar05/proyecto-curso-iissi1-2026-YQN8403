INSERT INTO usuarios(email, contraseña, nombre, telefono)
VALUES
('elsapogeneroso@gmail.com', 'Juan1308', 'Juan Hernández', '376493180'),
('vicguerodkumafu@hotmail.com', 'Chi90dor_43', 'Víctor Guerra', '376493197'),
('manolram@gmail.com', 'Manu_74', 'Manuel Ramírez', '618573998'),
('lavigilante@gmail.com', 'Vickyvig', 'Victoria Fernández', '668493540'),
('pabloperezgmail.com', 'PabloPer_', 'Pablo Pérez', '665748226'),
('palvilkumafu@hotmail.com', 'J1rafeit0r', 'Paloma Vílchez', '396426485'),
('aleparkumafu@hotmail.com', '_4lel1rics_', 'Alejandro Pardo', '454852575'),
('mariavazq@gmail.com', 'Mari_quilla95', 'María Vázquez', '661283038'),
('killidekumafu@hotmail.com', 'Ki11i.can', 'Killian Deco', '66442332'),
('vicmonfer@gmail.com', '_V1cM0n', 'Victor Mongil', '666320023');

INSERT INTO clientes(usuarioId, direccionEnvio)
VALUES
(1, 'Calle Miguel de Cervantes, nº1'),
(3, 'Calle Alonso de Cepeda, nº7'),
(4, 'Calle Marqués de Nervión, nº17, 6ºA'),
(5, 'Avenida Los Teatinos, nº7'),
(8, 'Calle Pagés del Corro nº98, 2ºA'),
(10, 'Avenida Virgen de la Esperanza, nº18');

INSERT INTO empleados(fechaIncorporacion, usuarioId, salario)
VALUES
('2020-10-02', 2, 19800),
('2020-09-01', 6, 20100),
('2022-08-15', 7, 19000),
('2018-03-27', 9, 22800);

INSERT INTO pedidos(fechaEnvio, fechaEntrega, direccionEntrega, comentario, valoracion, clienteId, empleadoId, fechaRealizacion)
VALUES
('2026-11-13', '2026-11-14', 'Calle Miguel de Cervantes nº1', 'Muy buen trato', 9, 1, 1, '2026-11-13');

INSERT INTO productos (nombre, descripcion, precioUnitario, valoracion)
VALUES
('Camisa Kumafu', 'Camiseta con el logo de Kumafu', 15.99, 8),
('Pantalón Kumafu', 'Pantalón con el logo de Kumafu', 21.99, 7),
('Chaqueta Kumafu', 'Chaqueta con el logo de Kumafu', 45.49, 9);

INSERT INTO lineaspedido(pedidoId, productoId, cantidadProducto, precioUnitario)
VALUES
(1, 3, 1, 45);
