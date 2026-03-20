package com.inmobiliaria.util;

import java.sql.Connection;
import java.sql.SQLException;

/**
 * Gestor central de conexiones.
 * Cambia USE_ONLINE a true para usar Clever Cloud,
 * o false para usar XAMPP local.
 */
public class DBManager {

    // ← Cambia a true para usar Clever Cloud
    private static final boolean USE_ONLINE = true;

    public static Connection getConnection() throws SQLException {
        if (USE_ONLINE) {
            return ConexionDBOnline.getConnection();
        } else {
            return ConexionDB.getConnection();
        }
    }

    public static void close(Connection con) {
        if (con != null) {
            try { con.close(); } catch (SQLException ignored) {}
        }
    }
}
