# Sesion 19 - Introduccion a MySQL y JDBC
## Academia Fibonacci | Semana 7

---

## Estructura de Archivos

```
sesion19/
├── sql/
│   ├── 01_crear_base_datos.sql         → Crea la BD 'tienda' y la tabla productos
│   ├── 02_insert_datos.sql             → INSERT: inserta productos de ejemplo
│   ├── 03_select_consultas.sql         → SELECT: consultas simples y avanzadas
│   ├── 04_update_delete.sql            → UPDATE y DELETE con ejemplos y advertencias
│   ├── 05_practica_academia_fibonacci.sql → BD completa con estudiantes, cursos e inscripciones
│   └── 06_ejercicios.sql               → Plantilla para los 5 ejercicios de la sesion
│
└── java/
    ├── ConexionBasica.java             → Primera conexion JDBC a MySQL
    └── VistaPrevia_ConexionProductos.java → Vista previa de SELECT con ResultSet
```

---

## Orden de Ejecucion en Clase

### Parte 1 – SQL Puro (MySQL Workbench o phpMyAdmin)
1. `01_crear_base_datos.sql`  → Crear la BD y la tabla
2. `02_insert_datos.sql`      → Insertar datos de ejemplo
3. `03_select_consultas.sql`  → Practicar consultas
4. `04_update_delete.sql`     → Modificar y eliminar datos
5. `05_practica_academia_fibonacci.sql` → BD del curso completa

### Parte 2 – Java con JDBC
1. Agregar `mysql-connector-j-8.x.x.jar` al proyecto (File > Project Structure > Libraries)
2. Ejecutar `ConexionBasica.java` → verificar que la conexion funcione
3. Mostrar `VistaPrevia_ConexionProductos.java` como adelanto de Sesion 20

### Tarea para casa
Completar los 5 ejercicios en `06_ejercicios.sql`

---

## Requisitos

| Herramienta            | Descarga                                     |
|------------------------|----------------------------------------------|
| XAMPP (MySQL + phpMyAdmin) | https://www.apachefriends.org             |
| MySQL Workbench        | https://dev.mysql.com/downloads/workbench/   |
| MySQL Connector/J (JAR) | https://dev.mysql.com/downloads/connector/j/ |
| IntelliJ IDEA / Eclipse | Para ejecutar el codigo Java                |

---

## Configuracion JDBC

```java
String URL      = "jdbc:mysql://localhost:3306/tienda";
String USUARIO  = "root";
String PASSWORD = "";   // Cambia si pusiste contrasena al instalar XAMPP
```

---

## Proxima Sesion (20)
- URL de conexion JDBC en detalle
- Objeto `Connection` y `DriverManager`
- Manejo de errores con `SQLException`
- Patron `try-with-resources`
- Clase de conexion reutilizable
