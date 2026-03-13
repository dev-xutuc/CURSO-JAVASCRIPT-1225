-- ============================================================
--  Academia Fibonacci | Semana 7 - Sesion 19
--  Script 04: UPDATE y DELETE - Modificar y Eliminar Datos
-- ============================================================

USE tienda;

-- ============================================================
-- UPDATE: Actualizar registros
-- ============================================================

-- Actualizar un campo de un producto especifico (por ID)
UPDATE productos
SET precio = 5499.99
WHERE id = 1;

-- Actualizar multiples campos a la vez
UPDATE productos
SET precio = 179.99,
    stock  = 60
WHERE id = 2;

-- Actualizar usando el valor actual (incrementar stock)
UPDATE productos
SET stock = stock + 10
WHERE categoria = 'Accesorios';

-- Aplicar descuento del 15% a todos los productos de Electronica
UPDATE productos
SET precio = precio * 0.85
WHERE categoria = 'Electronica';

-- ============================================================
-- ⚠  ATENCION: Sin WHERE afecta TODOS los registros
-- UPDATE productos SET precio = 0;  <-- NO ejecutar, esto cambia TODO
-- ============================================================

-- ============================================================
-- DELETE: Eliminar registros
-- ============================================================

-- Eliminar un producto por su ID
DELETE FROM productos WHERE id = 6;

-- Eliminar productos sin stock
DELETE FROM productos WHERE stock = 0;

-- Eliminar productos de una categoria con precio bajo
DELETE FROM productos WHERE categoria = 'Audio' AND precio < 100;

-- ============================================================
-- ⚠  ATENCION: Sin WHERE elimina TODOS los registros
-- DELETE FROM productos;  <-- NO ejecutar, esto borra TODO
-- ============================================================

-- Verificar el estado final de la tabla
SELECT * FROM productos ORDER BY id;
