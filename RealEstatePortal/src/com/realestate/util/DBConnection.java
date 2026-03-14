package com.realestate.util;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

/**
 * DBConnection.java
 * Equivalent to config/db.php in the original PHP project.
 * Manages MySQL database connection for the Real Estate Portal.
 */
public class DBConnection {

    // ── Update these to match your local MySQL setup ──
    private static final String HOST     = "localhost";
    private static final String PORT     = "3306";
    private static final String DATABASE = "real_estate_db";
    private static final String USER     = "root";
    private static final String PASSWORD = "";

    private static final String URL =
        "jdbc:mysql://" + HOST + ":" + PORT + "/" + DATABASE +
        "?useSSL=false&serverTimezone=UTC&allowPublicKeyRetrieval=true";

    private DBConnection() {}

    /**
     * Returns a new Connection. Caller is responsible for closing it.
     */
    public static Connection getConnection() throws SQLException {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
        } catch (ClassNotFoundException e) {
            throw new SQLException("MySQL JDBC Driver not found. " +
                "Add mysql-connector-java.jar to your classpath.", e);
        }
        return DriverManager.getConnection(URL, USER, PASSWORD);
    }

    /**
     * Silently closes a connection (null-safe).
     */
    public static void close(Connection conn) {
        if (conn != null) {
            try { conn.close(); } catch (SQLException ignored) {}
        }
    }
}
