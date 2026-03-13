-- ============================================================
-- SQL 1025 - CLASE 13: PREPARACION PARA ENTREVISTAS TECNICAS
-- Academia Fibonacci | Base de datos: EmpresaDB
-- ============================================================
-- 10 Problemas de dificultad progresiva:
--   #1  (Facil)      JOINs multiples: Empleados y sus Proyectos
--   #2  (Facil)      Total de horas por Departamento
--   #3  (Facil)      Empleados SIN proyectos asignados
--   #4  (Facil)      Proyectos con su conteo de empleados
--   #5  (Medio)      Empleado con mas horas por Proyecto
--   #6  (Medio)      Empleados asignados a mas de un Proyecto
--   #7  (Medio)      Duracion de Proyectos y horas promedio
--   #8  (Medio)      Top 3 empleados con mas horas totales
--   #9  (Avanzado)   Ranking departamental con Window Functions
--   #10 (Avanzado)   Proyectos que NO tienen empleados asignados
--                    y departamentos que NO tienen empleados
-- ============================================================

USE EmpresaDB;

-- ============================================================
-- RECORDATORIO RAPIDO DEL ESQUEMA
-- ============================================================
-- Departamentos : depto_id, nombre, ubicacion
-- Empleados     : empleado_id, nombre, apellido, email, depto_id
-- Proyectos     : proyecto_id, nombre, descripcion, fecha_inicio, fecha_fin
-- AsignacionesDeProyectos : asignacion_id, proyecto_id, empleado_id, horas_asignadas
-- LogEmpleados  : log_id, empleado_id, fecha_registro
-- ============================================================


-- ============================================================
-- PROBLEMA #1 (FACIL) | JOINs MULTIPLES
-- ============================================================
-- PREGUNTA:
-- Genera un reporte que muestre todos los empleados con los
-- proyectos a los que estan asignados y las horas dedicadas.
-- Ordena por nombre del empleado y, dentro de cada empleado,
-- por horas asignadas en orden descendente.
-- ------------------------------------------------------------
-- CONCEPTOS: JOIN, alias de tabla y columna, ORDER BY multiple
-- ------------------------------------------------------------

SELECT
    E.nombre          AS 'Nombre Empleado',
    E.apellido        AS 'Apellido Empleado',
    P.nombre          AS 'Nombre Proyecto',
    A.horas_asignadas AS 'Horas Asignadas'
FROM
    Empleados E
    JOIN AsignacionesDeProyectos A ON E.empleado_id = A.empleado_id
    JOIN Proyectos               P ON A.proyecto_id  = P.proyecto_id
ORDER BY
    E.nombre,               -- 1ro: orden alfabetico por nombre
    E.apellido,             -- 2do: desempate por apellido
    A.horas_asignadas DESC; -- 3ro: mas horas primero

-- TIP: para incluir empleados SIN proyectos -> LEFT JOIN
-- Carlos, Marta, Luis, Sofia y Fernando aparecerian con NULL


-- ============================================================
-- PROBLEMA #2 (FACIL) | SUM + GROUP BY
-- ============================================================
-- PREGUNTA:
-- El area de Recursos Humanos necesita saber cuantas horas
-- totales ha acumulado cada departamento en proyectos.
-- Muestra el nombre del departamento y el total de horas,
-- ordenado de mayor a menor. Incluye departamentos con 0 horas.
-- ------------------------------------------------------------
-- CONCEPTOS: SUM(), GROUP BY, LEFT JOIN, COALESCE, ORDER BY
-- ------------------------------------------------------------

SELECT
    D.nombre                             AS 'Departamento',
    COALESCE(SUM(A.horas_asignadas), 0)  AS 'Total Horas'
FROM
    Departamentos D
    LEFT JOIN Empleados               E ON D.depto_id    = E.depto_id
    LEFT JOIN AsignacionesDeProyectos A ON E.empleado_id = A.empleado_id
GROUP BY
    D.nombre
ORDER BY
    2 DESC;

-- TIP: sin LEFT JOIN los deptos con 0 horas desaparecen.
-- TIP: HAVING SUM(...) > 50 si solo quieres deptos activos.


-- ============================================================
-- PROBLEMA #3 (FACIL) | LEFT JOIN + IS NULL
-- ============================================================
-- PREGUNTA:
-- El gerente quiere saber que empleados NO tienen ningun
-- proyecto asignado para considerar reasignarlos.
-- Muestra nombre, apellido y departamento de esos empleados.
-- ------------------------------------------------------------
-- CONCEPTOS: LEFT JOIN, IS NULL, filtrar filas sin coincidencia
-- ------------------------------------------------------------

SELECT
    E.nombre    AS 'Nombre',
    E.apellido  AS 'Apellido',
    D.nombre    AS 'Departamento'
FROM
    Empleados E
    JOIN  Departamentos D             ON E.depto_id    = D.depto_id
    LEFT JOIN AsignacionesDeProyectos A ON E.empleado_id = A.empleado_id
WHERE
    A.asignacion_id IS NULL   -- solo filas donde NO hay coincidencia en AsignacionesDeProyectos
ORDER BY
    D.nombre, E.nombre;

-- TIP: el truco es hacer LEFT JOIN y filtrar WHERE [clave_derecha] IS NULL.
-- Esto es el patron "anti-join" muy comun en entrevistas.


-- ============================================================
-- PROBLEMA #4 (FACIL) | COUNT + GROUP BY + HAVING
-- ============================================================
-- PREGUNTA:
-- Genera un reporte de proyectos que muestre cuantos empleados
-- tiene asignado cada proyecto. Muestra solo los proyectos
-- con AL MENOS 2 empleados asignados, ordenados de mayor a menor.
-- ------------------------------------------------------------
-- CONCEPTOS: COUNT(), GROUP BY, HAVING, JOIN
-- ------------------------------------------------------------

SELECT
    P.nombre                       AS 'Proyecto',
    COUNT(A.empleado_id)           AS 'Total Empleados Asignados'
FROM
    Proyectos P
    JOIN AsignacionesDeProyectos A ON P.proyecto_id = A.proyecto_id
GROUP BY
    P.proyecto_id,
    P.nombre
HAVING COUNT(A.empleado_id) >= 2     -- filtra DESPUES de agrupar
ORDER BY
    2 DESC;

-- TIP: diferencia clave entre WHERE y HAVING:
--   WHERE  -> filtra filas ANTES de agrupar (no puede usar funciones de agregacion)
--   HAVING -> filtra grupos DESPUES de agrupar (puede usar SUM, COUNT, AVG...)


-- ============================================================
-- PROBLEMA #5 (MEDIO) | SUBCONSULTA + MAX
-- ============================================================
-- PREGUNTA:
-- Para cada proyecto, muestra el empleado que tiene asignadas
-- la MAYOR cantidad de horas. Si hay empate, muestra todos.
-- Muestra: nombre del proyecto, nombre del empleado y las horas.
-- ------------------------------------------------------------
-- CONCEPTOS: subconsulta correlacionada, MAX(), JOIN multiple
-- ------------------------------------------------------------

SELECT
    P.nombre          AS 'Proyecto',
    E.nombre          AS 'Nombre Empleado',
    E.apellido        AS 'Apellido Empleado',
    A.horas_asignadas AS 'Horas Asignadas'
FROM
    AsignacionesDeProyectos A
    JOIN Proyectos  P ON A.proyecto_id  = P.proyecto_id
    JOIN Empleados  E ON A.empleado_id  = E.empleado_id
WHERE
    -- Para cada proyecto, solo la fila con el maximo de horas
    A.horas_asignadas = (
        SELECT MAX(A2.horas_asignadas)
        FROM AsignacionesDeProyectos A2
        WHERE A2.proyecto_id = A.proyecto_id  -- correlacion: mismo proyecto
    )
ORDER BY
    P.nombre;

-- TIP: la subconsulta "correlacionada" se ejecuta una vez
-- por cada fila de la consulta exterior. Es potente pero
-- puede ser lenta en tablas grandes -> mencionar en entrevista.


-- ============================================================
-- PROBLEMA #6 (MEDIO) | HAVING con COUNT DISTINCT
-- ============================================================
-- PREGUNTA:
-- El CEO quiere identificar a los empleados mas comprometidos:
-- aquellos que estan asignados a MAS DE UN proyecto.
-- Muestra nombre, apellido y la cantidad de proyectos en los
-- que participan, ordenado de mayor a menor.
-- ------------------------------------------------------------
-- CONCEPTOS: COUNT(DISTINCT), GROUP BY, HAVING, JOIN
-- ------------------------------------------------------------

SELECT
    E.nombre                        AS 'Nombre',
    E.apellido                      AS 'Apellido',
    COUNT(DISTINCT A.proyecto_id)   AS 'Cantidad de Proyectos'
FROM
    Empleados E
    JOIN AsignacionesDeProyectos A ON E.empleado_id = A.empleado_id
GROUP BY
    E.empleado_id,
    E.nombre,
    E.apellido
HAVING COUNT(DISTINCT A.proyecto_id) > 1   -- solo empleados con mas de 1 proyecto
ORDER BY
    3 DESC;

-- TIP: COUNT(DISTINCT columna) evita contar duplicados.
-- En este caso nos asegura contar proyectos unicos por empleado.


-- ============================================================
-- PROBLEMA #7 (MEDIO) | FUNCIONES DE FECHA + PROMEDIO
-- ============================================================
-- PREGUNTA:
-- Genera un reporte de proyectos que muestre su nombre,
-- duracion en dias, el total de horas asignadas y el promedio
-- de horas por empleado en ese proyecto.
-- Ordena por duracion en dias de mayor a menor.
-- ------------------------------------------------------------
-- CONCEPTOS: DATEDIFF(), AVG(), ROUND(), GROUP BY, JOIN
-- ------------------------------------------------------------

SELECT
    P.nombre                                AS 'Proyecto',
    P.fecha_inicio                          AS 'Inicio',
    P.fecha_fin                             AS 'Fin',
    DATEDIFF(P.fecha_fin, P.fecha_inicio)   AS 'Duracion (dias)',
    SUM(A.horas_asignadas)                  AS 'Total Horas',
    COUNT(DISTINCT A.empleado_id)           AS 'Empleados Asignados',
    ROUND(AVG(A.horas_asignadas), 1)        AS 'Promedio Horas/Empleado'
FROM
    Proyectos P
    JOIN AsignacionesDeProyectos A ON P.proyecto_id = A.proyecto_id
GROUP BY
    P.proyecto_id,
    P.nombre,
    P.fecha_inicio,
    P.fecha_fin
ORDER BY
    DATEDIFF(P.fecha_fin, P.fecha_inicio) DESC;

-- TIP: DATEDIFF(fecha_fin, fecha_inicio) da la diferencia en dias.
-- Puedes mencionar DATE_FORMAT, TIMESTAMPDIFF y PERIOD_DIFF
-- como alternativas que conoces.


-- ============================================================
-- PROBLEMA #8 (MEDIO) | LIMIT + SUBCONSULTA + TOP N
-- ============================================================
-- PREGUNTA:
-- El area de reconocimiento quiere premiar a los 3 empleados
-- con mas horas totales trabajadas en todos sus proyectos.
-- Muestra nombre, apellido, departamento y total de horas.
-- ------------------------------------------------------------
-- CONCEPTOS: SUM(), GROUP BY, ORDER BY, LIMIT, JOIN multiple
-- ------------------------------------------------------------

SELECT
    E.nombre                    AS 'Nombre',
    E.apellido                  AS 'Apellido',
    D.nombre                    AS 'Departamento',
    SUM(A.horas_asignadas)      AS 'Total Horas'
FROM
    Empleados E
    JOIN Departamentos               D ON E.depto_id    = D.depto_id
    JOIN AsignacionesDeProyectos     A ON E.empleado_id = A.empleado_id
GROUP BY
    E.empleado_id,
    E.nombre,
    E.apellido,
    D.nombre
ORDER BY
    SUM(A.horas_asignadas) DESC
LIMIT 3;     -- solo los 3 primeros del resultado

-- TIP: LIMIT es simple pero en entrevistas pueden preguntarte
-- como obtener los TOP 3 por DEPARTAMENTO -> ahi necesitas
-- Window Functions (ver Problema #9).


-- ============================================================
-- PROBLEMA #9 (AVANZADO) | WINDOW FUNCTIONS: RANK()
-- ============================================================
-- PREGUNTA:
-- La empresa quiere identificar a los empleados mas productivos
-- de CADA departamento. Muestra nombre, apellido, departamento,
-- total de horas y su ranking dentro de su departamento.
-- El empleado con mas horas debe ser el #1 de su depto.
-- Incluye empleados sin proyectos (apareceran con 0 horas).
-- ------------------------------------------------------------
-- CONCEPTOS: RANK() OVER, PARTITION BY, GROUP BY + Window Func
-- ------------------------------------------------------------

SELECT
    E.nombre                              AS 'Nombre',
    E.apellido                            AS 'Apellido',
    D.nombre                              AS 'Departamento',
    COALESCE(SUM(A.horas_asignadas), 0)   AS 'Total Horas',

    RANK() OVER (
        PARTITION BY E.depto_id                                   -- reinicia el ranking por depto
        ORDER BY COALESCE(SUM(A.horas_asignadas), 0) DESC         -- mas horas = #1
    )                                     AS 'Ranking en Depto'

FROM
    Empleados E
    JOIN      Departamentos             D ON E.depto_id    = D.depto_id
    LEFT JOIN AsignacionesDeProyectos   A ON E.empleado_id = A.empleado_id
GROUP BY
    E.empleado_id, E.nombre, E.apellido, E.depto_id, D.nombre
ORDER BY
    E.depto_id,
    `Ranking en Depto`;

-- ------------------------------------------------------------
-- DIFERENCIAS ENTRE FUNCIONES DE RANKING (pregunta clasica):
-- ------------------------------------------------------------
-- Datos ejemplo: horas = [120, 80, 80, 40]
--
-- RANK()       -> 1, 2, 2, 4   empates comparten rango, SALTA el 3
-- DENSE_RANK() -> 1, 2, 2, 3   empates comparten rango, NO salta
-- ROW_NUMBER() -> 1, 2, 3, 4   nunca empata, numeros siempre unicos
-- ------------------------------------------------------------

-- Comparacion de las 3 funciones en una sola query:
SELECT
    E.nombre,
    E.apellido,
    D.nombre                                           AS 'Departamento',
    COALESCE(SUM(A.horas_asignadas), 0)                AS 'Total Horas',
    RANK()       OVER (PARTITION BY E.depto_id
                 ORDER BY COALESCE(SUM(A.horas_asignadas),0) DESC)  AS 'RANK',
    DENSE_RANK() OVER (PARTITION BY E.depto_id
                 ORDER BY COALESCE(SUM(A.horas_asignadas),0) DESC)  AS 'DENSE_RANK',
    ROW_NUMBER() OVER (PARTITION BY E.depto_id
                 ORDER BY COALESCE(SUM(A.horas_asignadas),0) DESC)  AS 'ROW_NUMBER'
FROM
    Empleados E
    JOIN      Departamentos             D ON E.depto_id    = D.depto_id
    LEFT JOIN AsignacionesDeProyectos   A ON E.empleado_id = A.empleado_id
GROUP BY
    E.empleado_id, E.nombre, E.apellido, E.depto_id, D.nombre
ORDER BY
    E.depto_id, 4 DESC;


-- ============================================================
-- PROBLEMA #10 (AVANZADO) | DOBLE ANTI-JOIN
-- ============================================================
-- PREGUNTA:
-- La auditoria necesita dos reportes en una sola consulta:
--   A) Proyectos que NO tienen ningun empleado asignado.
--   B) Departamentos que NO tienen ningun empleado registrado.
-- Usa UNION para combinar ambos resultados en un solo reporte.
-- ------------------------------------------------------------
-- CONCEPTOS: LEFT JOIN + IS NULL (anti-join), UNION, literales
-- ------------------------------------------------------------

-- Parte A: Proyectos sin empleados asignados
SELECT
    'Proyecto sin empleados'  AS 'Tipo de Alerta',
    P.nombre                  AS 'Nombre'
FROM
    Proyectos P
    LEFT JOIN AsignacionesDeProyectos A ON P.proyecto_id = A.proyecto_id
WHERE
    A.asignacion_id IS NULL

UNION

-- Parte B: Departamentos sin empleados registrados
SELECT
    'Departamento sin empleados' AS 'Tipo de Alerta',
    D.nombre                     AS 'Nombre'
FROM
    Departamentos D
    LEFT JOIN Empleados E ON D.depto_id = E.depto_id
WHERE
    E.empleado_id IS NULL

ORDER BY
    1, 2;  -- ordena por tipo de alerta y luego por nombre

-- TIP: UNION elimina duplicados automaticamente.
-- Usa UNION ALL si quieres conservar duplicados (mas rapido).
-- Ambas partes del UNION deben tener el mismo numero de columnas
-- y tipos de datos compatibles.


-- ============================================================
-- RESUMEN: CONCEPTOS CUBIERTOS HOY
-- ============================================================
-- #1  JOIN multiple (3 tablas) + ORDER BY multiple
-- #2  SUM, GROUP BY, LEFT JOIN, COALESCE para nulls
-- #3  Anti-join: LEFT JOIN + WHERE IS NULL
-- #4  COUNT, GROUP BY, HAVING para filtrar grupos
-- #5  Subconsulta correlacionada con MAX
-- #6  COUNT(DISTINCT) + HAVING para condiciones complejas
-- #7  DATEDIFF, AVG, ROUND, funciones de fecha
-- #8  Top N resultados con ORDER BY + LIMIT
-- #9  Window Functions: RANK / DENSE_RANK / ROW_NUMBER + PARTITION BY
-- #10 Doble anti-join + UNION para combinar resultados
-- ============================================================
-- ESTRATEGIA EN LA ENTREVISTA:
--   1. Lee el problema completo antes de escribir
--   2. Identifica tablas y relaciones
--   3. Piensa en voz alta
--   4. Empieza simple, luego agrega complejidad
--   5. Menciona optimizaciones e indices al final
-- ============================================================

-- FIN DEL ARCHIVO - CLASE 13 SQL 1025 - Academia Fibonacci
