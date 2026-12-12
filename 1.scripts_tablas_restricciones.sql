DROP TABLE IF EXISTS Ofertas;
DROP TABLE IF EXISTS Devoluciones;
DROP TABLE IF EXISTS Pagos;
DROP TABLE IF EXISTS LineasPedido;
DROP TABLE IF EXISTS Pedidos;
DROP TABLE IF EXISTS ColoresSecundarios;
DROP TABLE IF EXISTS ProductoConTalla;
DROP TABLE IF EXISTS Productos;
DROP TABLE IF EXISTS Tallas;
DROP TABLE IF EXISTS Colores;
DROP TABLE IF EXISTS Empleados;
DROP TABLE IF EXISTS Resenas;
DROP TABLE IF EXISTS Locales;
DROP TABLE IF EXISTS Ciudades;
DROP TABLE IF EXISTS ComunidadesAutonomas;
DROP TABLE IF EXISTS Clientes;
DROP TABLE IF EXISTS Usuarios;

CREATE TABLE Usuarios (
    id INT PRIMARY KEY AUTO_INCREMENT,
    email VARCHAR(255) UNIQUE NOT NULL,
    contraseña VARCHAR(255) NOT NULL,
    nombre VARCHAR(255) NOT NULL,
    apellidos VARCHAR(255) NOT NULL,
    telefono VARCHAR(255) NOT NULL
);

CREATE TABLE Clientes (
    id INT PRIMARY KEY AUTO_INCREMENT,
    usuarioId INT UNIQUE NOT NULL,
    direccionEnvio VARCHAR(255) NOT NULL,
    FOREIGN KEY (usuarioId) REFERENCES Usuarios(id)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

CREATE TABLE ComunidadesAutonomas (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR (255) UNIQUE NOT NULL
);

CREATE TABLE Ciudades (
    id INT PRIMARY KEY AUTO_INCREMENT,
    comunidadAutonomaId INT,
    nombre VARCHAR (255) NOT NULL,
    FOREIGN KEY (comunidadAutonomaId) REFERENCES ComunidadesAutonomas(id)
        ON DELETE SET NULL 
        ON UPDATE CASCADE
);

CREATE TABLE Locales (
    id INT PRIMARY KEY AUTO_INCREMENT,
    ciudadId INT,
    calle VARCHAR (255) NOT NULL,
    tipo ENUM('COMERCIO', 'ALMACÉN') NOT NULL,
    FOREIGN KEY (ciudadId) REFERENCES Ciudades(id)
        ON DELETE SET NULL
        ON UPDATE CASCADE
);

CREATE TABLE Resenas (
    id INT PRIMARY KEY AUTO_INCREMENT,
    clienteId INT,
    localId INT NOT NULL,
    asunto VARCHAR (63) NOT NULL,
    comentario TEXT NOT NULL,
    valoracion INT (2) CHECK (valoracion >= 1 AND valoracion <= 10) ,
    FOREIGN KEY (clienteId) REFERENCES Clientes(id)
        ON DELETE SET NULL
        ON UPDATE CASCADE,
   FOREIGN KEY (localId) REFERENCES Locales(id)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

CREATE TABLE Empleados (
    id INT PRIMARY KEY AUTO_INCREMENT,
    usuarioId INT UNIQUE NOT NULL,
    localId INT,
    fechaIncorporacion DATE NOT NULL,
	 salario DECIMAL(10, 2) NOT NULL CHECK (salario > 0),
    FOREIGN KEY (usuarioId) REFERENCES Usuarios(id)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
   FOREIGN KEY (localId) REFERENCES Locales(id)
        ON DELETE SET NULL
        ON UPDATE CASCADE
);

CREATE TABLE Colores (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR (255) UNIQUE NOT NULL
);

CREATE TABLE Tallas (
	 id INT PRIMARY KEY AUTO_INCREMENT,
	 nombre VARCHAR(255) UNIQUE NOT NULL,
	 esDeCalzado BOOLEAN NOT NULL,
	 esDeComplemento BOOLEAN NOT NULL
);
	

CREATE TABLE Productos (
    id INT PRIMARY KEY AUTO_INCREMENT,
    colorPrincipalId INT NOT NULL,
    nombre VARCHAR(255) NOT NULL,
    descripcion TEXT,
    precio DECIMAL(10, 2) NOT NULL CHECK (precio >= 0),
	 temporada ENUM('PRIMAVERA', 'VERANO','OTOÑO','INVIERNO','POLIVALENTE') NOT NULL,
    categoria ENUM('PRENDA','CALZADO','COMPLEMENTO') NOT NULL,
    valoracion INT(2) CHECK (valoracion >= 1 AND valoracion <= 10),
    FOREIGN KEY (colorPrincipalId) REFERENCES Colores(id)
    	ON DELETE CASCADE
		ON UPDATE CASCADE
);

CREATE TABLE ProductoConTalla(
	 id INT PRIMARY KEY AUTO_INCREMENT,
	 nombre VARCHAR(255) NOT NULL,
	 stock INT NOT NULL DEFAULT 0 CHECK (stock >= 0),
	 productoId INT NOT NULL,
	 tallaId INT NOT NULL,
	 FOREIGN KEY (productoId) REFERENCES Productos(id)
    	ON DELETE CASCADE
		ON UPDATE CASCADE,
	 FOREIGN KEY (tallaId) REFERENCES Tallas(id)
    	ON DELETE RESTRICT
		ON UPDATE CASCADE,
	 UNIQUE (productoId, tallaId)
);

CREATE TABLE ColoresSecundarios (
	 id INT PRIMARY KEY AUTO_INCREMENT,
	 productoId INT NOT NULL,
    colorId INT NOT NULL,
    FOREIGN KEY (productoId) REFERENCES Productos(id)
    	ON DELETE CASCADE
    	ON UPDATE CASCADE,
    FOREIGN KEY (colorId) REFERENCES Colores(id)
    	ON DELETE CASCADE
    	ON UPDATE CASCADE,
    UNIQUE (productoId,colorId)
);

CREATE TABLE Pedidos (
    id INT PRIMARY KEY AUTO_INCREMENT,
	 clienteId INT NOT NULL,
    empleadoId INT,
    localId INT NOT NULL,
    fechaRealizacion DATE NOT NULL DEFAULT (CURRENT_DATE()),
    fechaEnvio DATE,
    fechaEntrega DATE,
    direccionEntrega VARCHAR(255) NOT NULL,
    comentario TEXT,
    valoracion INT(2) CHECK (valoracion >= 1 AND valoracion <= 10),
    FOREIGN KEY (clienteId) REFERENCES Clientes(id)
        ON DELETE RESTRICT
		  ON UPDATE CASCADE,
    FOREIGN KEY (empleadoId) REFERENCES Empleados(id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,
    FOREIGN KEY (localId) REFERENCES Locales(id)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    CONSTRAINT chk_fechas_pedido CHECK (
        (fechaEnvio IS NULL OR fechaEnvio >= fechaRealizacion) AND
        (fechaEntrega IS NULL OR (fechaEnvio IS NOT NULL AND fechaEntrega >= fechaEnvio))
    )
);

CREATE TABLE LineasPedido (
    id INT PRIMARY KEY AUTO_INCREMENT,
    pedidoId INT NOT NULL,
    productoConTallaId INT NOT NULL,
    cantidadProducto INT NOT NULL CHECK (cantidadProducto > 0),
    precioUnitario DECIMAL(10, 2) NOT NULL CHECK (precioUnitario >= 0),
    FOREIGN KEY (pedidoId) REFERENCES Pedidos(id)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    FOREIGN KEY (productoConTallaId) REFERENCES ProductoConTalla(id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,
    UNIQUE (pedidoId, productoConTallaid)
);

CREATE TABLE Pagos (
    id INT PRIMARY KEY AUTO_INCREMENT,
    pedidoId INT NOT NULL,
    cantidad DECIMAL(10, 2) NOT NULL CHECK (cantidad > 0),
    FOREIGN KEY (pedidoId) REFERENCES Pedidos(id)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

CREATE TABLE Devoluciones (
    id INT PRIMARY KEY AUTO_INCREMENT,
    pedidoId INT UNIQUE NOT NULL,
    fechaSolicitud DATE NOT NULL,
    descripcion TEXT,
    FOREIGN KEY (pedidoId) REFERENCES Pedidos(id)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

CREATE TABLE Ofertas (
    id INT PRIMARY KEY AUTO_INCREMENT,
    productoId INT NOT NULL,
    porcentajeDescuento DECIMAL(4, 2) NOT NULL CHECK (porcentajeDescuento > 0 AND porcentajeDescuento <= 1),
    fechaInicio DATE NOT NULL,
    fechaFin DATE,
    FOREIGN KEY (productoId) REFERENCES Productos(id)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
   CONSTRAINT chk_fechas_oferta CHECK (
        fechaFin IS NULL OR fechaInicio < fechaFin
    )
);
