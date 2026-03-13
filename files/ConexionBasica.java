import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

/**
 * Academia Fibonacci | Semana 7 - Sesion 19
 * ConexionBasica.java
 *
 * Primera conexion a MySQL usando JDBC.
 * Muestra los componentes esenciales: URL, usuario, contrasena y Connection.
 *
 * PREREQUISITOS:
 *  1. Tener MySQL / XAMPP corriendo.
 *  2. Haber ejecutado el script 01_crear_base_datos.sql.
 *  3. Agregar mysql-connector-j-8.x.x.jar al classpath del proyecto.
 */
public class ConexionBasica {

    // ─── Datos de conexion ───────────────────────────────────────────────────
    //  Formato: jdbc:mysql://<host>:<puerto>/<nombre_base_datos>
    private static final String URL      = "jdbc:mysql://localhost:3306/tienda";
    private static final String USUARIO  = "root";
    private static final String PASSWORD = "";          // Cambia si tienes contrasena

    public static void main(String[] args) {

        System.out.println("=== Academia Fibonacci - Conexion JDBC ===");
        System.out.println("Intentando conectar a: " + URL);
        System.out.println("Usuario: " + USUARIO);
        System.out.println("==========================================");

        try {
            // 1. Establecer la conexion
            Connection conexion = DriverManager.getConnection(URL, USUARIO, PASSWORD);

            System.out.println("✓ Conexion exitosa a MySQL!");
            System.out.println("  Base de datos: " + conexion.getCatalog());

            // 2. Verificar que la conexion esta activa
            if (!conexion.isClosed()) {
                System.out.println("  Estado: Conexion abierta y activa.");
            }

            // 3. Cerrar la conexion (SIEMPRE cerrar cuando ya no se necesite)
            conexion.close();

            if (conexion.isClosed()) {
                System.out.println("✓ Conexion cerrada correctamente.");
            }

        } catch (SQLException e) {
            System.out.println("✗ Error de conexion: " + e.getMessage());
            System.out.println("  Codigo de error SQL: " + e.getErrorCode());
            System.out.println("\nPosibles causas:");
            System.out.println("  - MySQL no esta corriendo (inicia XAMPP)");
            System.out.println("  - La base de datos 'tienda' no existe");
            System.out.println("  - Usuario o contrasena incorrectos");
            System.out.println("  - El JAR del conector no esta en el classpath");
        }
    }
}
