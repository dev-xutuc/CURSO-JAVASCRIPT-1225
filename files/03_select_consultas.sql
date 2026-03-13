-- ============================================================
--  Academia Fibonacci | Semana 7 - Sesion 19
--  Script 03: SELECT - Consultar Datos
-- ============================================================

USE tienda;

-- ============================================================
-- 1. Seleccionar todos los registros y todas las columnas
-- ============================================================
SELECT * FROM productos;

-- ============================================================
-- 2. Seleccionar columnas especificas
-- ============================================================
SELECT nombre, precio FROM productos;

-- ============================================================
-- 3. Filtrar con WHERE
-- ============================================================

-- Filtrar por categoria (texto exacto)
SELECT * FROM productos WHERE categoria = 'Electronica';

-- Filtrar por precio mayor a 500
SELECT * FROM productos WHERE precio > 500;

-- Filtrar por rango de stock (AND)
SELECT * FROM productos WHERE stock >= 20 AND stock <= 50;

-- Filtrar por categoria O precio bajo (OR)
SELECT * FROM productos WHERE categoria = 'Audio' OR precio < 300;

-- ============================================================
-- 4. Ordenar resultados (ORDER BY)
-- ============================================================

-- Precio de menor a mayor (ASC = ascendente)
SELECT * FROM productos ORDER BY precio ASC;

-- Precio de mayor a menor (DESC = descendente)
SELECT * FROM productos ORDER BY precio DESC;

-- Ordenar por categoria y luego por precio
SELECT * FROM productos ORDER BY categoria ASC, precio DESC;

-- ============================================================
-- 5. Limitar cantidad de resultados
-- ============================================================
SELECT * FROM productos LIMIT 3;

-- Los 3 mas caros
SELECT * FROM productos ORDER BY precio DESC LIMIT 3;

-- ============================================================
-- 6. Combinar filtros (consulta completa)
-- ============================================================
SELECT nombre, precio
FROM productos
WHERE categoria = 'Accesorios' AND precio < 500
ORDER BY precio DESC;

-- ============================================================
-- 7. Funciones de agregacion
-- ============================================================

-- Contar cuantos productos hay
SELECT COUNT(*) AS total_productos FROM productos;

-- Precio promedio
SELECT AVG(precio) AS precio_promedio FROM productos;

-- Precio maximo y minimo
SELECT MAX(precio) AS precio_max, MIN(precio) AS precio_min FROM productos;

-- Total del valor en stock (precio * stock)
SELECT SUM(precio * stock) AS valor_total_inventario FROM productos;

-- ============================================================
-- 8. Agrupar resultados (GROUP BY)
-- ============================================================
SELECT categoria, COUNT(*) AS cantidad, AVG(precio) AS precio_promedio
FROM productos
GROUP BY categoria
ORDER BY cantidad DESC;
