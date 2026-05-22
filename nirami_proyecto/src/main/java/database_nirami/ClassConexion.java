package database_nirami;

import java.sql.Connection;
import java.sql.DriverManager;

public class ClassConexion {

    public static Connection MetodoConexion() {
        Connection base = null;
        try {
            base = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/nirami", "root", "#Aprendiz2024");
            System.out.println("Conectado correctamente");
        } catch (Exception e) {
            System.err.println("Error: " + e.getMessage());
            e.printStackTrace();
        }
        return base;
    }
}
