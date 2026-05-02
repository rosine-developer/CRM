package com.rpcrm.dao;

import com.rpcrm.model.Department;
import com.rpcrm.config.DatabaseConfig;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

/**
 * Data Access Object for Department operations
 */
public class DepartmentDAO {

    /**
     * Get all departments
     */
    /**
     * Get all departments
     */
    public List<Department> getAllDepartments() throws SQLException {
        List<Department> departments = new ArrayList<>();
        String sql = "SELECT * FROM departments ORDER BY department_name";

        try (Connection conn = DatabaseConfig.getConnection();
                PreparedStatement stmt = conn.prepareStatement(sql);
                ResultSet rs = stmt.executeQuery()) {

            while (rs.next()) {
                Department dept = new Department();
                dept.setDepartmentId(rs.getInt("department_id"));
                dept.setDepartmentName(rs.getString("department_name"));
                dept.setDepartmentCode(rs.getString("department_code"));
                dept.setDescription(rs.getString("description"));
                dept.setPassCode(rs.getString("pass_code"));
                dept.setCreatedAt(rs.getTimestamp("created_at"));
                dept.setUpdatedAt(rs.getTimestamp("updated_at"));
                departments.add(dept);
            }
        }

        return departments;
    }

    /**
     * Get department by ID
     */
    public Department getDepartmentById(int departmentId) throws SQLException {
        String sql = "SELECT * FROM departments WHERE department_id = ?";

        try (Connection conn = DatabaseConfig.getConnection();
                PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, departmentId);

            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    Department dept = new Department();
                    dept.setDepartmentId(rs.getInt("department_id"));
                    dept.setDepartmentName(rs.getString("department_name"));
                    dept.setDepartmentCode(rs.getString("department_code"));
                    dept.setDescription(rs.getString("description"));
                    dept.setPassCode(rs.getString("pass_code"));
                    dept.setCreatedAt(rs.getTimestamp("created_at"));
                    dept.setUpdatedAt(rs.getTimestamp("updated_at"));
                    return dept;
                }
            }
        }

        return null;
    }

    /**
     * Get department by code
     */
    public Department getDepartmentByCode(String departmentCode) throws SQLException {
        String sql = "SELECT * FROM departments WHERE department_code = ?";

        try (Connection conn = DatabaseConfig.getConnection();
                PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setString(1, departmentCode);

            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    Department dept = new Department();
                    dept.setDepartmentId(rs.getInt("department_id"));
                    dept.setDepartmentName(rs.getString("department_name"));
                    dept.setDepartmentCode(rs.getString("department_code"));
                    dept.setDescription(rs.getString("description"));
                    dept.setPassCode(rs.getString("pass_code"));
                    dept.setCreatedAt(rs.getTimestamp("created_at"));
                    dept.setUpdatedAt(rs.getTimestamp("updated_at"));
                    return dept;
                }
            }
        }

        return null;
    }

    /**
     * Get student count by department
     */
    public int getStudentCountByDepartment(int departmentId) throws SQLException {
        String sql = "SELECT COUNT(*) as count FROM students WHERE department_id = ? AND status = 'Active'";

        try (Connection conn = DatabaseConfig.getConnection();
                PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, departmentId);

            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    return rs.getInt("count");
                }
            }
        }

        return 0;
    }

    /**
     * Add new department
     */
    public boolean addDepartment(Department department) throws SQLException {
        String sql = "INSERT INTO departments (department_name, department_code, description, pass_code) VALUES (?, ?, ?, ?)";

        try (Connection conn = DatabaseConfig.getConnection();
                PreparedStatement stmt = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {

            stmt.setString(1, department.getDepartmentName());
            stmt.setString(2, department.getDepartmentCode());
            stmt.setString(3, department.getDescription());
            stmt.setString(4, department.getPassCode());

            int rowsAffected = stmt.executeUpdate();

            if (rowsAffected > 0) {
                try (ResultSet generatedKeys = stmt.getGeneratedKeys()) {
                    if (generatedKeys.next()) {
                        department.setDepartmentId(generatedKeys.getInt(1));
                    }
                }
                return true;
            }
        }
        return false;
    }
}
