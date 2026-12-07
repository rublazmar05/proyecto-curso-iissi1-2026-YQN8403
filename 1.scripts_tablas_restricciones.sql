DROP TABLE IF EXISTS Ofertas;
DROP TABLE IF EXISTS Devoluciones;
DROP TABLE IF EXISTS Pagos;
DROP TABLE IF EXISTS LineasPedido;
DROP TABLE IF EXISTS Pedidos;
DROP TABLE IF EXISTS Accesorios;
DROP TABLE IF EXISTS Prendas;
DROP TABLE IF EXISTS tallasPrenda;
DROP TABLE IF EXISTS Calzados;
DROP TABLE IF EXISTS Productos;
DROP TABLE IF EXISTS Colores;
DROP TABLE IF EXISTS Empleados;
DROP TABLE IF EXISTS Resenas;
DROP TABLE IF EXISTS Locales;
DROP TABLE IF EXISTS Ciudades;
DROP TABLE IF EXISTS ComunidadesAutonomas;
DROP TABLE IF EXISTS Clientes;
DROP TABLE IF EXISTS Usuarios;
DROP TABLE IF EXISTS Locales;
DROP TABLE IF EXISTS Ciudades;
DROP TABLE IF EXISTS ComunidadesAutonomas;


CREATE TABLE ComunidadesAutonomas (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(255) NOT NULL UNIQUE
);

CREATE TABLE Ciudades (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(255) NOT NULL,
    comunidadAutonomaId INT NOT NULL,
    FOREIGN KEY (comunidadAutonomaId) REFERENCES ComunidadesAutonomas(id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE
);

CREATE TABLE Locales (
    id INT PRIMARY KEY AUTO_INCREMENT,
    calle VARCHAR(255) NOT NULL,
    tipo VARCHAR(50) NOT NULL,
    ciudadId INT NOT NULL,
    FOREIGN KEY (ciudadId) REFERENCES Ciudades(id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE
);

CREATE TABLE Usuarios (
    id INT PRIMARY KEY AUTO_INCREMENT,
    email VARCHAR(255) UNIQUE NOT NULL,
    contraseña VARCHAR(255) NOT NULL,
    nombre VARCHAR(255) NOT NULL,
    apellido VARCHAR(255) NOT NULL,
    telefono VARCHAR(255) NOT NULL
);

<<<<<<< HEAD
CREATE TABLE Empleados (
    id INT PRIMARY KEY AUTO_INCREMENT,
    fechaIncorporacion DATE NOT NULL,
    usuarioId INT UNIQUE NOT NULL,
    localId INT,
    salario DECIMAL(10, 2) NOT NULL CHECK (salario > 0),
    FOREIGN KEY (usuarioId) REFERENCES Usuarios(id)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    FOREIGN KEY (localId) REFERENCES Locales(id)
        ON DELETE SET NULL
        ON UPDATE CASCADE
);

=======
>>>>>>> d183620549e59bfce02fd6f4a87d88d0bfcf1451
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
    nombre VARCHAR (255) NOT NULL
);

CREATE TABLE Ciudades (
    id INT PRIMARY KEY AUTO_INCREMENT,
    comunidadAutonomaId INT,
    nombre VARCHAR (255) NOT NULL,
    FOREIGN KEY (comunidadAutonomaId) REFERENCES comunidadesAutonomas(id)
        ON DELETE SET NULL 
        ON UPDATE CASCADE
);

CREATE TABLE Locales (
    id INT PRIMARY KEY AUTO_INCREMENT,
    ciudadId INT,
    calle VARCHAR (255) NOT NULL,
    tipo ENUM('COMERCIO', 'ALMACÉN') NOT NULL,
    FOREIGN KEY (ciudadId) REFERENCES ciudades(id)
        ON DELETE SET NULL
        ON UPDATE CASCADE
);

CREATE TABLE Resenas (
    id INT PRIMARY KEY AUTO_INCREMENT,
    clienteId INT,
    localId INT NOT NULL,
    asunto VARCHAR (63) NOT NULL,
    comentario TEXT,
    valoracion INT (2) CHECK (valoracion >= 1 AND valoracion <= 10) ,
    FOREIGN KEY (clienteId) REFERENCES clientes(id)
        ON DELETE SET NULL
        ON UPDATE CASCADE,
   FOREIGN KEY (localId) REFERENCES locales(id)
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
   FOREIGN KEY (localId) REFERENCES locales(id)
        ON DELETE SET NULL
        ON UPDATE CASCADE
);

CREATE TABLE Colores (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR (255) NOT NULL
);

CREATE TABLE Productos (
    id INT PRIMARY KEY AUTO_INCREMENT,
    colorId INT NOT NULL,
    nombre VARCHAR(255) NOT NULL,
    descripcion TEXT,
    precioUnitario DECIMAL(10, 2) NOT NULL CHECK (precioUnitario >= 0),
    stock INT NOT NULL DEFAULT 0 CHECK (stock >= 0),
    valoracion INT(2) CHECK (valoracion >= 1 AND valoracion <= 10),
    FOREIGN KEY (colorId) REFERENCES colores(id)
    		 ON UPDATE CASCADE
);

CREATE TABLE Calzados (
    id INT PRIMARY KEY AUTO_INCREMENT,
    productoId INT UNIQUE NOT NULL,
    talla INT (2) NOT NULL,
    FOREIGN KEY (productoId) REFERENCES Productos(id)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

CREATE TABLE tallasPrenda (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR (255) UNIQUE NOT NULL
);

CREATE TABLE Prendas (
    id INT PRIMARY KEY AUTO_INCREMENT,
    productoId INT UNIQUE NOT NULL,
    tallaId INT,
    temporadaPrenda ENUM ('PRIMAVERA', 'VERANO', 'OTOÑO', 'INVIERNO'),
    FOREIGN KEY (productoId) REFERENCES Productos(id)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
      FOREIGN KEY (tallaId) REFERENCES tallasPrenda(id)
        ON UPDATE CASCADE
);

CREATE TABLE Accesorios (
    id INT PRIMARY KEY AUTO_INCREMENT,
    productoId INT UNIQUE NOT NULL,
    esElectronico BOOLEAN NOT NULL,
    FOREIGN KEY (productoId) REFERENCES Productos(id)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

CREATE TABLE Pedidos (
    id INT PRIMARY KEY AUTO_INCREMENT,
	 clienteId INT NOT NULL,
    empleadoId INT,
    localId INT,
    fechaRealizacion DATE NOT NULL DEFAULT (CURRENT_DATE()),
    fechaEnvio DATE,
    fechaEntrega DATE,
    direccionEntrega VARCHAR(255) NOT NULL,
    comentario TEXT,
    valoracion INT(2) CHECK (valoracion >= 1 AND valoracion <= 10),
<<<<<<< HEAD
    clienteId INT NOT NULL,
    empleadoId INT,
    localId INT NOT NULL, 
=======
>>>>>>> d183620549e59bfce02fd6f4a87d88d0bfcf1451
    FOREIGN KEY (clienteId) REFERENCES Clientes(id)
        ON UPDATE CASCADE,
    FOREIGN KEY (empleadoId) REFERENCES Empleados(id)
        ON DELETE SET NULL
        ON UPDATE CASCADE,
<<<<<<< HEAD
    FOREIGN KEY (localId) REFERENCES Locales(id)
        ON DELETE RESTRICT
=======
   FOREIGN KEY (localId) REFERENCES locales(id)
        ON DELETE SET NULL
>>>>>>> d183620549e59bfce02fd6f4a87d88d0bfcf1451
        ON UPDATE CASCADE,
    CONSTRAINT chk_fechas_pedido CHECK (
        (fechaEnvio IS NULL OR fechaEnvio >= fechaRealizacion) AND
        (fechaEntrega IS NULL OR (fechaEnvio IS NOT NULL AND fechaEntrega >= fechaEnvio))
    )
);

CREATE TABLE LineasPedido (
    id INT PRIMARY KEY AUTO_INCREMENT,
    pedidoId INT NOT NULL,
    productoId INT NOT NULL,
    cantidadProducto INT NOT NULL CHECK (cantidadProducto > 0),
    precioUnitario DECIMAL(10, 2) NOT NULL CHECK (precioUnitario >= 0),
    FOREIGN KEY (pedidoId) REFERENCES Pedidos(id)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    FOREIGN KEY (productoId) REFERENCES Productos(id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,
    UNIQUE (pedidoId, productoId)
);

CREATE TABLE Pagos (
    id INT PRIMARY KEY AUTO_INCREMENT,
    pedidoId INT NOT NULL,
    importe DECIMAL(10, 2) NOT NULL CHECK (importe > 0),
    FOREIGN KEY (pedidoId) REFERENCES Pedidos(id)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

CREATE TABLE Devoluciones (
    id INT PRIMARY KEY AUTO_INCREMENT,
    pedidoId INT NOT NULL,
    fechaSolicitud DATE NOT NULL,
    descripcion TEXT,
    FOREIGN KEY (pedidoId) REFERENCES Pedidos(id)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

<<<<<<< HEAD
=======
CREATE TABLE Ofertas (
    id INT PRIMARY KEY AUTO_INCREMENT,
    productoId INT NOT NULL,
    descuento DECIMAL(3, 2) NOT NULL,
    fechaInicio DATE NOT NULL,
    fechaFin DATE,
    FOREIGN KEY (productoId) REFERENCES Pedidos(id)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
   CONSTRAINT chk_fechas_oferta CHECK (
        fechaFin IS NULL OR fechaInicio < fechaFin
    )
);
>>>>>>> d183620549e59bfce02fd6f4a87d88d0bfcf1451
