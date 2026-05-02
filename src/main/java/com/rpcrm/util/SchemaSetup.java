package com.rpcrm.util;

import com.rpcrm.config.DatabaseConfig;
import java.sql.*;

public class SchemaSetup {
    public static void main(String[] args) {
        String sql = "CREATE TABLE IF NOT EXISTS alumni (" +
                "alumni_id INT PRIMARY KEY AUTO_INCREMENT, " +
                "name VARCHAR(100) NOT NULL, " +
                "email VARCHAR(100) NOT NULL UNIQUE, " +
                "phone VARCHAR(20), " +
                "program VARCHAR(100) NOT NULL, " +
                "graduation_year INT NOT NULL, " +
                "job_status VARCHAR(50) DEFAULT 'Unemployed', " +
                "current_employer VARCHAR(100), " +
                "created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP, " +
                "updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP" +
                ")";
        try (Connection conn = DatabaseConfig.getConnection();
                Statement stmt = conn.createStatement()) {
            stmt.execute(sql);
            System.out.println("Alumni table checked/created successfully.");

            // Check if created_at/updated_at exist
            ResultSet rs = conn.getMetaData().getColumns(null, null, "alumni", "created_at");
            if (!rs.next()) {
                System.out.println("Adding created_at/updated_at columns...");
                stmt.execute("ALTER TABLE alumni ADD COLUMN created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP");
                stmt.execute(
                        "ALTER TABLE alumni ADD COLUMN updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP");
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
