-- ============================================================
--  Academia Fibonacci | Semana 7 - Sesion 19
--  Script 06: Ejercicios de la Sesion
-- ============================================================

USE tienda;

-- ============================================================
-- EJERCICIO 1: Crear tabla de productos con descripcion
-- ============================================================
-- Crea la siguiente tabla e inserta 5 productos

CREATE TABLE IF NOT EXISTS productos_ejercicio (
    id          INT          PRIMARY KEY AUTO_INCREMENT,
    nombre      VARCHAR(100) NOT NULL,
    descripcion TEXT,
    precio      DOUBLE       NOT NULL,
    stock       INT          DEFAULT 0,
    categoria   VARCHAR(50)
);

-- TU CODIGO AQUI: Inserta 5 productos
-- INSERT INTO productos_ejercicio ...


-- ============================================================
-- EJERCICIO 2: Consultas SELECT
-- ============================================================
-- Ejecuta estas consultas sobre la tabla productos_ejercicio

-- a) Todos los productos
-- SELECT ...

-- b) Productos con precio mayor a 100
-- SELECT ...

-- c) Productos ordenados por stock (de mayor a menor)
-- SELECT ...

-- d) Solo productos de categoria 'Electronica'
-- SELECT ...


-- ============================================================
-- EJERCICIO 3: Tabla de empleados
-- ============================================================
CREATE TABLE IF NOT EXISTS empleados (
    id                  INT          PRIMARY KEY AUTO_INCREMENT,
    nombre              VARCHAR(100) NOT NULL,
    puesto              VARCHAR(50),
    salario             DOUBLE       DEFAULT 0,
    departamento        VARCHAR(50),
    fecha_contratacion  DATE
);

-- TU CODIGO AQUI: Inserta 5 empleados
-- INSERT INTO empleados ...


-- ============================================================
-- EJERCICIO 4: UPDATE y DELETE sobre empleados
-- ============================================================

-- a) Aumentar 10% el salario de todos los empleados de 'Ventas'
-- UPDATE empleados SET salario = salario * 1.10 WHERE departamento = 'Ventas';

-- b) Cambiar el puesto de un empleado especifico (usa su id)
-- UPDATE empleados SET puesto = 'Gerente' WHERE id = ?;

-- c) Eliminar empleados con salario menor a 3000
-- DELETE FROM empleados WHERE salario < 3000;


-- ============================================================
-- EJERCICIO 5: Base de datos de biblioteca
-- ============================================================
CREATE DATABASE IF NOT EXISTS biblioteca;
USE biblioteca;

-- Tabla: libros
CREATE TABLE IF NOT EXISTS libros (
    id           INT          PRIMARY KEY AUTO_INCREMENT,
    titulo       VARCHAR(200) NOT NULL,
    autor        VARCHAR(100),
    isbn         VARCHAR(20)  UNIQUE,
    disponible   BOOLEAN      DEFAULT TRUE
);

-- Tabla: prestamos
CREATE TABLE IF NOT EXISTS prestamos (
    id                INT  PRIMARY KEY AUTO_INCREMENT,
    libro_id          INT  NOT NULL,
    fecha_prestamo    DATE NOT NULL,
    fecha_devolucion  DATE,
    FOREIGN KEY (libro_id) REFERENCES libros(id)
);

-- TU CODIGO AQUI: Inserta 3 libros y 2 prestamos
-- INSERT INTO libros ...
-- INSERT INTO prestamos ...

-- Verificar con un SELECT
-- SELECT l.titulo, l.autor, p.fecha_prestamo, p.fecha_devolucion
-- FROM prestamos p
-- JOIN libros l ON p.libro_id = l.id;
