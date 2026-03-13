-- ============================================================
--  Academia Fibonacci | Semana 7 - Sesion 19
--  Script 05: Base de Datos de Practica - Academia Fibonacci
-- ============================================================

-- Crear la base de datos del curso
CREATE DATABASE IF NOT EXISTS academia_fibonacci;
USE academia_fibonacci;

-- ============================================================
-- Tabla: estudiantes
-- ============================================================
CREATE TABLE IF NOT EXISTS estudiantes (
    id                 INT          PRIMARY KEY AUTO_INCREMENT,
    nombre             VARCHAR(100) NOT NULL,
    email              VARCHAR(100) UNIQUE,
    edad               INT,
    carrera            VARCHAR(50),
    promedio           DOUBLE       DEFAULT 0,
    activo             BOOLEAN      DEFAULT TRUE,
    fecha_inscripcion  DATE
);

-- Insertar estudiantes de prueba
INSERT INTO estudiantes (nombre, email, edad, carrera, promedio, fecha_inscripcion)
VALUES
    ('Ana Garcia',     'ana@email.com',    20, 'Ingenieria en Sistemas',  85.5, '2024-01-10'),
    ('Luis Martinez',  'luis@email.com',   22, 'Ingenieria Industrial',   78.3, '2024-01-12'),
    ('Maria Lopez',    'maria@email.com',  19, 'Ingenieria en Sistemas',  92.1, '2024-01-15'),
    ('Carlos Perez',   'carlos@email.com', 21, 'Ingenieria Mecanica',     80.0, '2024-01-18'),
    ('Sofia Ramirez',  'sofia@email.com',  20, 'Ingenieria en Sistemas',  88.7, '2024-01-20');

-- ============================================================
-- Tabla: cursos
-- ============================================================
CREATE TABLE IF NOT EXISTS cursos (
    id          INT          PRIMARY KEY AUTO_INCREMENT,
    nombre      VARCHAR(100) NOT NULL,
    descripcion TEXT,
    duracion_hr INT,
    precio      DOUBLE       DEFAULT 0,
    activo      BOOLEAN      DEFAULT TRUE
);

INSERT INTO cursos (nombre, descripcion, duracion_hr, precio)
VALUES
    ('Python Basico',       'Introduccion a la programacion con Python', 40, 750.00),
    ('Java y JDBC',         'Programacion orientada a objetos con Java', 60, 950.00),
    ('MySQL Avanzado',      'Bases de datos relacionales avanzadas',     35, 650.00),
    ('Desarrollo Web',      'HTML, CSS, JavaScript y React',             80, 1200.00),
    ('JavaScript Moderno',  'ES6+, Node.js y React',                     50, 850.00);

-- ============================================================
-- Tabla: inscripciones (relacion entre estudiantes y cursos)
-- ============================================================
CREATE TABLE IF NOT EXISTS inscripciones (
    id              INT  PRIMARY KEY AUTO_INCREMENT,
    estudiante_id   INT  NOT NULL,
    curso_id        INT  NOT NULL,
    fecha           DATE,
    calificacion    DOUBLE DEFAULT NULL,
    FOREIGN KEY (estudiante_id) REFERENCES estudiantes(id),
    FOREIGN KEY (curso_id)      REFERENCES cursos(id)
);

INSERT INTO inscripciones (estudiante_id, curso_id, fecha, calificacion)
VALUES
    (1, 1, '2024-01-15', 90.0),
    (1, 2, '2024-01-15', 85.5),
    (2, 1, '2024-01-16', 78.0),
    (3, 2, '2024-01-17', 95.0),
    (3, 3, '2024-01-17', 88.5),
    (4, 4, '2024-01-18', 80.0),
    (5, 1, '2024-01-20', 92.0),
    (5, 5, '2024-01-20', 87.0);

-- ============================================================
-- Consultas de verificacion
-- ============================================================

-- Ver todos los estudiantes
SELECT * FROM estudiantes;

-- Ver todos los cursos
SELECT * FROM cursos;

-- Ver inscripciones con nombres (JOIN)
SELECT
    e.nombre    AS estudiante,
    c.nombre    AS curso,
    i.fecha     AS fecha_inscripcion,
    i.calificacion
FROM inscripciones i
JOIN estudiantes e ON i.estudiante_id = e.id
JOIN cursos      c ON i.curso_id      = c.id
ORDER BY e.nombre, c.nombre;

-- Cuantos cursos tiene cada estudiante
SELECT
    e.nombre     AS estudiante,
    COUNT(i.id)  AS cursos_inscritos
FROM estudiantes e
LEFT JOIN inscripciones i ON e.id = i.estudiante_id
GROUP BY e.id, e.nombre
ORDER BY cursos_inscritos DESC;
