package com.bookstore.util;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;
import java.sql.Statement;

public class DatabaseConnection {
    private static final String URL = "jdbc:h2:mem:bookstore;DB_CLOSE_DELAY=-1";
    private static final String USER = "sa";
    private static final String PASSWORD = "";

    static {
        try {
            Class.forName("org.h2.Driver");
            init();
        } catch (ClassNotFoundException | SQLException e) {
            e.printStackTrace();
        }
    }

    public static Connection getConnection() throws SQLException {
        return DriverManager.getConnection(URL, USER, PASSWORD);
    }

    private static void init() throws SQLException {
        try (Connection conn = getConnection();
             Statement stmt = conn.createStatement()) {
            
            // Create Books table
            stmt.execute("CREATE TABLE IF NOT EXISTS books (" +
                    "id INT AUTO_INCREMENT PRIMARY KEY, " +
                    "title VARCHAR(255) NOT NULL, " +
                    "author VARCHAR(255) NOT NULL, " +
                    "price DOUBLE NOT NULL)");

            // Create Users table
            stmt.execute("CREATE TABLE IF NOT EXISTS users (" +
                    "id INT AUTO_INCREMENT PRIMARY KEY, " +
                    "email VARCHAR(255) UNIQUE NOT NULL, " +
                    "password VARCHAR(255) NOT NULL, " +
                    "role VARCHAR(50) NOT NULL)");

            // Seed data if empty
            if (!stmt.executeQuery("SELECT COUNT(*) FROM books").next() || stmt.getResultSet().getInt(1) == 0) {
                stmt.execute("INSERT INTO books (title, author, price) VALUES " +
                        "('Effective Java', 'Joshua Bloch', 45.00), " +
                        "('Clean Code', 'Robert C. Martin', 40.00), " +
                        "('Head First Java', 'Kathy Sierra', 35.00)");
            }
            
             // Seed Admin user
            stmt.execute("MERGE INTO users KEY(email) VALUES (1, 'admin@bookstore.com', 'admin123', 'ADMIN')");
        }
    }
}
