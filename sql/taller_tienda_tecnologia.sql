-- ============================================================
-- TALLER PRACTICO: SENTENCIAS SQL DDL, DML Y DQL
-- Fundamentos de Bases de Datos - MySQL
-- Base de datos: TiendaTecnologiaBD (tablas Categoria y Producto)
-- Modelo: Categoria (1) -------- (N) Producto
-- Autor: ujuanpolanco
--
-- Nota: ejecutar este script UNA sola vez sobre una base de datos
-- limpia, para no insertar registros duplicados. El orden es
-- DDL -> DML -> DQL.
-- ============================================================


-- ============================================================
-- NIVEL 1. DDL - MODELO DE ESTRUCTURA BASICA
-- ============================================================

-- Ejercicio 1: Crear la base de datos TiendaTecnologiaBD sin error si ya existe.
CREATE DATABASE IF NOT EXISTS TiendaTecnologiaBD
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_spanish_ci;

-- Ejercicio 2: Seleccionar la base de datos creada para trabajar sobre ella.
USE TiendaTecnologiaBD;

-- Ejercicio 3: Crear la tabla Categoria.
CREATE TABLE Categoria (
    CategoriaID     INT          NOT NULL AUTO_INCREMENT,
    NombreCategoria VARCHAR(60)  NOT NULL,
    Descripcion     VARCHAR(150),
    CONSTRAINT PK_Categoria PRIMARY KEY (CategoriaID)
);

-- Verificacion ejercicio 3: estructura de la tabla Categoria.
DESCRIBE Categoria;

-- Ejercicio 4: Crear la tabla Producto con CategoriaID como clave foranea.
CREATE TABLE Producto (
    ProductoID     INT           NOT NULL AUTO_INCREMENT,
    NombreProducto VARCHAR(100)  NOT NULL,
    Marca          VARCHAR(50),
    Precio         DECIMAL(10,2) NOT NULL,
    Stock          INT           NOT NULL DEFAULT 0,
    CategoriaID    INT           NOT NULL,
    CONSTRAINT PK_Producto PRIMARY KEY (ProductoID),
    CONSTRAINT FK_Producto_Categoria
        FOREIGN KEY (CategoriaID)
        REFERENCES Categoria (CategoriaID)
);

-- Verificacion ejercicio 4: estructura de la tabla Producto.
DESCRIBE Producto;


-- ============================================================
-- NIVEL 2. DML - DATOS BASICOS
-- ============================================================

-- Ejercicio 5: Insertar cinco categorias con su descripcion.
INSERT INTO Categoria (NombreCategoria, Descripcion) VALUES
('Computadores',   'Equipos portátiles y de escritorio para hogar y oficina'),
('Periféricos',    'Dispositivos de entrada y salida como mouse, teclados y audífonos'),
('Almacenamiento', 'Memorias USB, discos duros y unidades de estado sólido'),
('Telefonía',      'Teléfonos celulares y accesorios de comunicación'),
('Redes',          'Routers, switches y equipos de conectividad');

-- Verificacion ejercicio 5: categorias insertadas.
SELECT * FROM Categoria;

-- Ejercicio 6: Insertar ocho productos, cada uno con una categoria existente.
INSERT INTO Producto (NombreProducto, Marca, Precio, Stock, CategoriaID) VALUES
('Computador portátil IdeaPad 3',     'Lenovo',   2499900.00, 12, 1),
('Computador de escritorio Pavilion', 'HP',       3199000.00,  6, 1),
('Mouse inalámbrico M170',            'Logitech',   59900.00, 40, 2),
('Teclado inalámbrico K380',          'Logitech',  169900.00, 18, 2),
('Memoria USB 64GB',                  'Kingston',   39900.00, 60, 3),
('Disco SSD 1TB NV2',                 'Kingston',  289900.00, 15, 3),
('Celular Galaxy A35',                'Samsung',  1349900.00,  8, 4),
('Router Archer C6',                  'TP-Link',   219900.00,  4, 5);

-- Verificacion ejercicio 6: productos insertados.
SELECT * FROM Producto;

-- MySQL Workbench trae activo el "safe update mode", que bloquea UPDATE y
-- DELETE cuyo WHERE no usa la clave primaria (Error 1175). Se desactiva solo
-- para los ejercicios 7 a 9 y se vuelve a activar al terminar.
SET SQL_SAFE_UPDATES = 0;

-- Ejercicio 7: Modificar el precio del 'Mouse inalámbrico M170' a $70.000.
UPDATE Producto
SET Precio = 70000.00
WHERE NombreProducto = 'Mouse inalámbrico M170';

-- Verificacion ejercicio 7: el mouse queda con precio 70000.00.
SELECT NombreProducto, Precio FROM Producto WHERE NombreProducto = 'Mouse inalámbrico M170';

-- Ejercicio 8: Actualizar el stock del 'Router Archer C6' a 10 unidades.
UPDATE Producto
SET Stock = 10
WHERE NombreProducto = 'Router Archer C6';

-- Verificacion ejercicio 8: el router queda con 10 unidades.
SELECT NombreProducto, Stock FROM Producto WHERE NombreProducto = 'Router Archer C6';

-- Ejercicio 9: Eliminar el producto 'Memoria USB 64GB'.
DELETE FROM Producto
WHERE NombreProducto = 'Memoria USB 64GB';

-- Verificacion ejercicio 9: ya no existe la memoria USB (0 filas).
SELECT * FROM Producto WHERE NombreProducto = 'Memoria USB 64GB';

SET SQL_SAFE_UPDATES = 1;


-- ============================================================
-- NIVEL 3. DQL - CONSULTAS BASICAS
-- ============================================================

-- Ejercicio 10: Consultar todos los registros de la tabla Categoria.
SELECT *
FROM Categoria;

-- Ejercicio 11: Consultar todos los productos registrados.
SELECT *
FROM Producto;

-- Ejercicio 12: Mostrar unicamente el nombre, la marca y el precio de los productos.
SELECT NombreProducto, Marca, Precio
FROM Producto;

-- Ejercicio 13: Consultar los productos cuyo precio sea superior a $200.000.
SELECT *
FROM Producto
WHERE Precio > 200000;

-- Ejercicio 14: Consultar los productos con stock menor o igual a 10 unidades.
SELECT *
FROM Producto
WHERE Stock <= 10;

-- Ejercicio 15: Mostrar los productos cuya marca sea 'Logitech'.
SELECT *
FROM Producto
WHERE Marca = 'Logitech';

-- Ejercicio 16: Consultar los productos cuyo precio este entre $100.000 y $1.000.000.
SELECT *
FROM Producto
WHERE Precio BETWEEN 100000 AND 1000000;

-- Ejercicio 17: Mostrar los productos cuyo nombre comience por la letra 'C'.
SELECT *
FROM Producto
WHERE NombreProducto LIKE 'C%';

-- Ejercicio 18: Consultar todos los productos ordenados por precio de menor a mayor.
SELECT *
FROM Producto
ORDER BY Precio ASC;

-- Ejercicio 19: Consultar todos los productos ordenados por stock de mayor a menor.
SELECT *
FROM Producto
ORDER BY Stock DESC;

-- Ejercicio 20: Mostrar los productos de las categorias con CategoriaID 1 o 2.
SELECT *
FROM Producto
WHERE CategoriaID IN (1, 2);
