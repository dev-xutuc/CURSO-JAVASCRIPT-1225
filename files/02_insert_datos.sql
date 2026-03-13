-- ============================================================
--  Academia Fibonacci | Semana 7 - Sesion 19
--  Script 02: INSERT - Insertar Datos
-- ============================================================

USE tienda;

-- ============================================================
-- Insertar un solo producto
-- ============================================================
INSERT INTO productos (nombre, precio, stock, categoria, fecha_registro)
VALUES ('Laptop HP', 5999.99, 10, 'Electronica', '2024-01-15');

-- ============================================================
-- Insertar varios productos en una sola sentencia
-- ============================================================
INSERT INTO productos (nombre, precio, stock, categoria, fecha_registro)
VALUES
    ('Mouse Logitech',    199.99,  50, 'Accesorios', '2024-01-15'),
    ('Teclado Mecanico',  599.99,  25, 'Accesorios', '2024-01-16'),
    ('Monitor Samsung',  2499.99,  15, 'Electronica', '2024-01-16'),
    ('Audifonos Sony',    899.99,  30, 'Audio',       '2024-01-17');

-- ============================================================
-- Insertar especificando TODAS las columnas (id = NULL → AUTO_INCREMENT)
-- ============================================================
INSERT INTO productos
VALUES (NULL, 'Webcam HD', 349.99, 20, 'Accesorios', '2024-01-17');

-- Verificar los datos insertados
SELECT * FROM productos;
