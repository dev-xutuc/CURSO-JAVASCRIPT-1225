import java.sql.*;

/**
 * Academia Fibonacci | Semana 7 - Sesion 19
 * VistaPrevia_ConexionProductos.java
 *
 * Vista previa de lo que aprenderemos en Sesion 20 y 21:
 * ejecutar un SELECT y recorrer el ResultSet.
 *
 * Este archivo es solo para que los estudiantes adelanten y experimenten.
 * Se explicara en detalle en las proximas sesiones.
 */
public class VistaPrevia_ConexionProductos {

    private static final String URL      = "jdbc:mysql://localhost:3306/tienda";
    private static final String USUARIO  = "root";
    private static final String PASSWORD = "";

    public static void main(String[] args) {

        // try-with-resources: cierra la conexion automaticamente al terminar
        try (Connection conexion = DriverManager.getConnection(URL, USUARIO, PASSWORD)) {

            System.out.println("✓ Conectado a MySQL\n");

            // ── Ejecutar un SELECT ────────────────────────────────────────────
            String sql = "SELECT id, nombre, precio, categoria FROM productos ORDER BY precio DESC";

            Statement stmt       = conexion.createStatement();
            ResultSet resultados = stmt.executeQuery(sql);

            // ── Recorrer los resultados ───────────────────────────────────────
            System.out.printf("%-4s %-20s %-10s %-15s%n", "ID", "Nombre", "Precio", "Categoria");
            System.out.println("-".repeat(55));

            while (resultados.next()) {
                int    id        = resultados.getInt("id");
                String nombre    = resultados.getString("nombre");
                double precio    = resultados.getDouble("precio");
                String categoria = resultados.getString("categoria");

                System.out.printf("%-4d %-20s Q%-9.2f %-15s%n", id, nombre, precio, categoria);
            }

            System.out.println("\n(Detalle completo en Sesion 20 y 21)");

        } catch (SQLException e) {
            System.out.println("✗ Error: " + e.getMessage());
        }
    }
}
