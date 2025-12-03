create database boleteria
use boleteria;

CREATE TABLE Usuarios (
    id_usuario INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    correo VARCHAR(150) NOT NULL UNIQUE, 
    password VARCHAR(255) NOT NULL,
    rol VARCHAR(20) NOT NULL DEFAULT 'cliente'
    );


INSERT INTO Usuarios (nombre, correo, password, rol)
VALUES ('Admin1', 'admin1@gmail.com', 'admin12345', 'administrador');

INSERT INTO Usuarios (nombre, correo, password, rol)
VALUES ('Admin2', 'admin2@gmail.com', 'admin1234', 'administrador');

INSERT INTO Usuarios (nombre, correo, password, rol)
VALUES ('Admin4', 'admin4@gmail.com', 'admin123', 'administrador');
    select * from Eventos;
    select * from Usuarios;
    
    CREATE TABLE Eventos (
    id_evento INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(200) NOT NULL,
    descripcion TEXT NOT NULL,
    fecha DATETIME NOT NULL,
    foto VARCHAR(255),
    ubicacion VARCHAR(255),
    entradas_totales INT NOT NULL,
    entradas_disponibles INT NOT NULL,
    precio DECIMAL(10, 2) NOT NULL,
    CHECK (entradas_disponibles <= entradas_totales)
);

CREATE TABLE Ventas (
    id_venta INT AUTO_INCREMENT PRIMARY KEY,
    id_usuario INT NOT NULL,
    id_evento INT NOT NULL,
    cantidad INT NOT NULL,
    precio_total DECIMAL(10, 2) NOT NULL,
    fecha_venta TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (id_usuario) REFERENCES usuarios(id_usuario),
    FOREIGN KEY (id_evento) REFERENCES eventos(id_evento)
);
ALTER TABLE Ventas
ADD COLUMN codigo_confirmacion VARCHAR(10) UNIQUE NOT NULL;






