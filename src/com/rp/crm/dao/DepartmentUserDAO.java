package com.rp.crm.dao;

import com.rp.crm.model.DepartmentUser;
import com.rp.crm.util.DatabaseConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

/**
 * Data Access Object for DepartmentUser operations
 */
public class DepartmentUserDAO {

    /**
     * Authenticate department user
     */
    public DepartmentUser authenticate(int departmentId, String username, String password) throws SQLException {
        String sql = "SELECT du.*, d.department_name, d.department_code " +
                "FROM department_users du " +
                "JOIN departments d ON du.department_id = d.department_id " +
                "WHERE du.department_id = ? AND du.username = ? AND du.password = ?";

        try (Connection conn = DatabaseConnection.getConnection();
                PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, departmentId);
            stmt.setString(2, username.trim());
            stmt.setString(3, password);

            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    DepartmentUser user = new DepartmentUser();
                    user.setDeptUserId(rs.getInt("dept_user_id"));
                    user.setDepartmentId(rs.getInt("department_id"));
                    user.setUsername(rs.getString("username"));
                    user.setPassword(rs.getString("password"));
                    user.setEmail(rs.getString("email"));
                    user.setFullName(rs.getString("full_name"));
                    user.setCreatedAt(rs.getTimestamp("created_at"));
                    user.setDepartmentName(rs.getString("department_name"));
                    user.setDepartmentCode(rs.getString("department_code"));
                    return user;
                }
            }
        }

        return null;
    }

    /**
     * Register new department user
     */
    public boolean registerUser(DepartmentUser user) throws SQLException {
        String sql = "INSERT INTO department_users (department_id, username, password, email, full_name) " +
                "VALUES (?, ?, ?, ?, ?)";

        try (Connection conn = DatabaseConnection.getConnection();
                PreparedStatement stmt = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {

            stmt.setInt(1, user.getDepartmentId());
            stmt.setString(2, user.getUsername().trim());
            stmt.setString(3, user.getPassword());
            stmt.setString(4, user.getEmail().trim());
            stmt.setString(5, user.getFullName());

            int rowsAffected = stmt.executeUpdate();

            if (rowsAffected > 0) {
                try (ResultSet generatedKeys = stmt.getGeneratedKeys()) {
                    if (generatedKeys.next()) {
                        user.setDeptUserId(generatedKeys.getInt(1));
                    }
                }
                return true;
            }
        }

        return false;
    }

    /**
     * Check if username exists in department
     */
    public boolean usernameExists(int departmentId, String username) throws SQLException {
        String sql = "SELECT COUNT(*) as count FROM department_users " +
                "WHERE department_id = ? AND username = ?";

        try (Connection conn = DatabaseConnection.getConnection();
                PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, departmentId);
            stmt.setString(2, username.trim());

            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    return rs.getInt("count") > 0;
                }
            }
        }

        return false;
    }

    /**
     * Check if email exists
     */
    public boolean emailExists(String email) throws SQLException {
        String sql = "SELECT COUNT(*) as count FROM department_users WHERE email = ?";

        try (Connection conn = DatabaseConnection.getConnection();
                PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setString(1, email.trim());

            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    return rs.getInt("count") > 0;
                }
            }
        }

        return false;
    }

    /**
     * Get all users in a department
     */
    public List<DepartmentUser> getUsersByDepartment(int departmentId) throws SQLException {
        List<DepartmentUser> users = new ArrayList<>();
        String sql = "SELECT du.*, d.department_name, d.department_code " +
                "FROM department_users du " +
                "JOIN departments d ON du.department_id = d.department_id " +
                "WHERE du.department_id = ? " +
                "ORDER BY du.created_at DESC";

        try (Connection conn = DatabaseConnection.getConnection();
                PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, departmentId);

            try (ResultSet rs = stmt.executeQuery()) {
                while (rs.next()) {
                    DepartmentUser user = new DepartmentUser();
                    user.setDeptUserId(rs.getInt("dept_user_id"));
                    user.setDepartmentId(rs.getInt("department_id"));
                    user.setUsername(rs.getString("username"));
                    user.setEmail(rs.getString("email"));
                    user.setFullName(rs.getString("full_name"));
                    user.setCreatedAt(rs.getTimestamp("created_at"));
                    user.setDepartmentName(rs.getString("department_name"));
                    user.setDepartmentCode(rs.getString("department_code"));
                    users.add(user);
                }
            }
        }

        return users;
    }
}
