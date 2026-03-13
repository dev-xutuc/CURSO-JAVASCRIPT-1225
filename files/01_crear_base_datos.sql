-- ============================================================
--  Academia Fibonacci | Semana 7 - Sesion 19
--  Script 01: Crear Base de Datos y Tablas
-- ============================================================

-- Crear la base de datos
CREATE DATABASE IF NOT EXISTS tienda;

-- Seleccionar la base de datos
USE tienda;

-- Ver todas las bases de datos disponibles
SHOW DATABASES;

-- ============================================================
-- Crear tabla de productos
-- ============================================================
CREATE TABLE IF NOT EXISTS productos (
    id               INT          PRIMARY KEY AUTO_INCREMENT,
    nombre           VARCHAR(100) NOT NULL,
    precio           DOUBLE       NOT NULL,
    stock            INT          DEFAULT 0,
    categoria        VARCHAR(50),
    fecha_registro   DATE
);

-- Ver la estructura de la tabla
DESCRIBE productos;

-- Ver todas las tablas de la base de datos
SHOW TABLES;
