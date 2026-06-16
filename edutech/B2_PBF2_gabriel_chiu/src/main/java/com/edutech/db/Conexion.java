package com.edutech.db;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;
import javax.swing.JOptionPane;

/**
 * Conexion.java — Patrón Singleton para JDBC a edutech_db
 * Estudiante : Gabriel Chiu | Carnet: 2026118
 * Correo     : gchiu-2026118@kinal.edu.gt
 */
public class Conexion {

    private static final String DRIVER = "com.mysql.cj.jdbc.Driver";
    private static final String URL    =
        "jdbc:mysql://localhost:3306/edutech_db"
        + "?useSSL=false&serverTimezone=UTC&allowPublicKeyRetrieval=true";
    private static final String USER = "root";
    private static final String PASS = "";   // cambia si tu MySQL tiene contraseña

    private static Connection instancia = null;

    private Conexion() {}

    public static Connection getInstancia() {
        try {
            if (instancia == null || instancia.isClosed()) {
                Class.forName(DRIVER);
                instancia = DriverManager.getConnection(URL, USER, PASS);
            }
        } catch (ClassNotFoundException e) {
            JOptionPane.showMessageDialog(null,
                "Driver MySQL no encontrado.\n"
                + "Ejecuta: mvn package  para descargar dependencias.",
                "Error de Driver", JOptionPane.ERROR_MESSAGE);
        } catch (SQLException e) {
            JOptionPane.showMessageDialog(null,
                "No se pudo conectar a edutech_db:\n" + e.getMessage()
                + "\n\nVerifica que MySQL esté corriendo y que hayas\n"
                + "ejecutado los scripts SQL primero.",
                "Error de Conexion", JOptionPane.ERROR_MESSAGE);
        }
        return instancia;
    }

    public static void cerrar() {
        try {
            if (instancia != null && !instancia.isClosed()) {
                instancia.close();
                instancia = null;
            }
        } catch (SQLException e) {
            System.err.println("Error al cerrar conexion: " + e.getMessage());
        }
    }
}
