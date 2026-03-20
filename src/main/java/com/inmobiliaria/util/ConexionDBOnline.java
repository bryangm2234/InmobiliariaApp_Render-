package com.inmobiliaria.util;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

/**
 * Conexión a la base de datos ONLINE (Clever Cloud MySQL)
 */
public class ConexionDBOnline {

    // ─── Credenciales Clever Cloud ─────────────────────────────
    private static final String HOST     = "biwlo4zwqpqrfkcptasu-mysql.services.clever-cloud.com";
    private static final String PORT     = "3306";
    private static final String DATABASE = "biwlo4zwqpqrfkcptasu";
    private static final String USUARIO  = "u3phob6kjpvah9fz";
    private static final String PASSWORD = "2nJrWVpyzO5UGlO8r69t";

    private static final String URL =
        "jdbc:mysql://" + HOST + ":" + PORT + "/" + DATABASE +
        "?useSSL=true&serverTimezone=America/Bogota&characterEncoding=UTF-8" +
        "&useUnicode=true&allowPublicKeyRetrieval=true";

    static {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
        } catch (ClassNotFoundException e) {
            throw new RuntimeException("Driver MySQL no encontrado", e);
        }
    }

    public static Connection getConnection() throws SQLException {
        return DriverManager.getConnection(URL, USUARIO, PASSWORD);
    }

    public static void close(Connection con) {
        if (con != null) {
            try { con.close(); } catch (SQLException ignored) {}
        }
    }
}
