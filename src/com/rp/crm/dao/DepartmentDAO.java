package com.rp.crm.dao;

import com.rp.crm.model.Department;
import com.rp.crm.util.DatabaseConnection;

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
    public List<Department> getAllDepartments() throws SQLException {
        List<Department> departments = new ArrayList<>();
        String sql = "SELECT * FROM departments ORDER BY department_name";

        try (Connection conn = DatabaseConnection.getConnection();
                PreparedStatement stmt = conn.prepareStatement(sql);
                ResultSet rs = stmt.executeQuery()) {

            while (rs.next()) {
                Department dept = new Department();
                dept.setDepartmentId(rs.getInt("department_id"));
                dept.setDepartmentName(rs.getString("department_name"));
                dept.setDepartmentCode(rs.getString("department_code"));
                dept.setDescription(rs.getString("description"));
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

        try (Connection conn = DatabaseConnection.getConnection();
                PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, departmentId);

            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    Department dept = new Department();
                    dept.setDepartmentId(rs.getInt("department_id"));
                    dept.setDepartmentName(rs.getString("department_name"));
                    dept.setDepartmentCode(rs.getString("department_code"));
                    dept.setDescription(rs.getString("description"));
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

        try (Connection conn = DatabaseConnection.getConnection();
                PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setString(1, departmentCode);

            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    Department dept = new Department();
                    dept.setDepartmentId(rs.getInt("department_id"));
                    dept.setDepartmentName(rs.getString("department_name"));
                    dept.setDepartmentCode(rs.getString("department_code"));
                    dept.setDescription(rs.getString("description"));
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

        try (Connection conn = DatabaseConnection.getConnection();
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
}
