package com.logmaster.dao;

import com.zaxxer.hikari.HikariConfig;
import com.zaxxer.hikari.HikariDataSource;

import java.sql.Connection;
import java.sql.SQLException;

public final class DB {

    // XAMPP MySQL Configuration
    private static final String URL =
            "jdbc:mysql://localhost:3306/logmaster_db?useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=UTC";
    private static final String USER = "root";
    private static final String PASS = ""; // XAMPP default (empty password)

    private static final HikariDataSource ds;

    static {
        try {
            // Load MySQL Driver explicitly
            Class.forName("com.mysql.cj.jdbc.Driver");

            HikariConfig cfg = new HikariConfig();
            cfg.setJdbcUrl(URL);
            cfg.setUsername(USER);
            cfg.setPassword(PASS);
            cfg.setDriverClassName("com.mysql.cj.jdbc.Driver");

            cfg.setMaximumPoolSize(10);
            cfg.setMinimumIdle(2);
            cfg.setConnectionTimeout(30000);
            cfg.setPoolName("LogMasterPool");

            // Performance and safety defaults
            cfg.addDataSourceProperty("cachePrepStmts", "true");
            cfg.addDataSourceProperty("prepStmtCacheSize", "250");
            cfg.addDataSourceProperty("prepStmtCacheSqlLimit", "2048");
            cfg.addDataSourceProperty("useServerPrepStmts", "true");

            ds = new HikariDataSource(cfg);

            // Test connection
            try (Connection testConn = ds.getConnection()) {
                System.out.println("✅ DB Connection Pool initialized successfully");
                System.out.println("   URL: " + URL);
                System.out.println("   Pool: " + cfg.getPoolName());
            }
        } catch (ClassNotFoundException e) {
            String msg = "❌ MySQL Driver not found! Make sure mysql-connector-j is in dependencies. Error: " + e.getMessage();
            System.err.println(msg);
            throw new ExceptionInInitializerError(msg);
        } catch (SQLException e) {
            String msg = "❌ Cannot connect to database!\n" +
                    "   URL: " + URL + "\n" +
                    "   Error: " + e.getMessage() + "\n" +
                    "   Please verify:\n" +
                    "   1. XAMPP MySQL is running\n" +
                    "   2. Database 'logmaster_db' exists\n" +
                    "   3. Run setup-database.bat to create schema";
            System.err.println(msg);
            throw new ExceptionInInitializerError(msg);
        } catch (Exception e) {
            String msg = "❌ DB initialization failed: " + e.getMessage();
            System.err.println(msg);
            e.printStackTrace();
            throw new ExceptionInInitializerError(msg);
        }
    }

    private DB() {}

    public static Connection getConnection() throws SQLException {
        try {
            return ds.getConnection();
        } catch (SQLException e) {
            System.err.println("❌ Failed to get connection from pool: " + e.getMessage());
            throw e;
        }
    }

    public static void shutdown() {
        if (ds != null && !ds.isClosed()) {
            ds.close();
            System.out.println("✅ DB Connection Pool closed");
        }
    }
}
