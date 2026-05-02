package com.rpcrm.dao;

import com.rpcrm.config.DatabaseConfig;
import com.rpcrm.model.Student;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

/**
 * StudentDAO - Data Access Object for Student operations
 * Handles all database operations for student management
 */
public class StudentDAO {

    /**
     * Add new student with duplicate email check
     * 
     * @param student Student object
     * @return true if successful, false otherwise
     */
    public boolean addStudent(Student student) {
        // Check for duplicate email
        if (isEmailExists(student.getEmail())) {
            System.err.println("Student with email " + student.getEmail() + " already exists");
            return false;
        }

        String sql = "INSERT INTO students (name, email, phone, program, year, enrollment_date, status, created_by, department_id) "
                +
                "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)";

        try (Connection conn = DatabaseConfig.getConnection();
                PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setString(1, student.getName().trim());
            stmt.setString(2, student.getEmail().trim());
            stmt.setString(3, student.getPhone() != null ? student.getPhone().trim() : null);
            stmt.setString(4, student.getProgram().trim());
            stmt.setInt(5, student.getYear());
            stmt.setDate(6, student.getEnrollmentDate());
            stmt.setString(7, student.getStatus() != null ? student.getStatus() : "Active");
            stmt.setObject(8, student.getCreatedBy());
            stmt.setObject(9, student.getDepartmentId());

            int rowsAffected = stmt.executeUpdate();
            return rowsAffected > 0;

        } catch (SQLException e) {
            System.err.println("Error adding student: " + e.getMessage());
            e.printStackTrace();
            return false;
        }
    }

    /**
     * Get student by ID
     * 
     * @param studentId Student ID
     * @return Student object or null
     */
    public Student getStudentById(int studentId) {
        String sql = "SELECT * FROM students WHERE student_id = ?";

        try (Connection conn = DatabaseConfig.getConnection();
                PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, studentId);
            ResultSet rs = stmt.executeQuery();

            if (rs.next()) {
                return extractStudentFromResultSet(rs);
            }

        } catch (SQLException e) {
            System.err.println("Error getting student: " + e.getMessage());
            e.printStackTrace();
        }

        return null;
    }

    /**
     * Get all students
     * 
     * @return List of all students
     */
    public List<Student> getAllStudents() {
        List<Student> students = new ArrayList<>();
        String sql = "SELECT * FROM students ORDER BY created_at DESC";

        try (Connection conn = DatabaseConfig.getConnection();
                Statement stmt = conn.createStatement();
                ResultSet rs = stmt.executeQuery(sql)) {

            while (rs.next()) {
                students.add(extractStudentFromResultSet(rs));
            }

        } catch (SQLException e) {
            System.err.println("Error getting all students: " + e.getMessage());
            e.printStackTrace();
        }

        return students;
    }

    /**
     * Update student information
     * 
     * @param student Student object with updated data
     * @return true if successful, false otherwise
     */
    public boolean updateStudent(Student student) {
        String sql = "UPDATE students SET name = ?, email = ?, phone = ?, program = ?, " +
                "year = ?, enrollment_date = ?, status = ? WHERE student_id = ?";

        try (Connection conn = DatabaseConfig.getConnection();
                PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setString(1, student.getName().trim());
            stmt.setString(2, student.getEmail().trim());
            stmt.setString(3, student.getPhone() != null ? student.getPhone().trim() : null);
            stmt.setString(4, student.getProgram().trim());
            stmt.setInt(5, student.getYear());
            stmt.setDate(6, student.getEnrollmentDate());
            stmt.setString(7, student.getStatus());
            stmt.setInt(8, student.getStudentId());

            int rowsAffected = stmt.executeUpdate();
            return rowsAffected > 0;

        } catch (SQLException e) {
            System.err.println("Error updating student: " + e.getMessage());
            e.printStackTrace();
            return false;
        }
    }

    /**
     * Delete student
     * 
     * @param studentId Student ID
     * @return true if successful, false otherwise
     */
    public boolean deleteStudent(int studentId) {
        String sql = "DELETE FROM students WHERE student_id = ?";

        try (Connection conn = DatabaseConfig.getConnection();
                PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, studentId);
            int rowsAffected = stmt.executeUpdate();
            return rowsAffected > 0;

        } catch (SQLException e) {
            System.err.println("Error deleting student: " + e.getMessage());
            e.printStackTrace();
            return false;
        }
    }

    /**
     * Search students by keyword (name, email, or program)
     * 
     * @param keyword Search keyword
     * @return List of matching students
     */
    public List<Student> searchStudents(String keyword) {
        List<Student> students = new ArrayList<>();
        String sql = "SELECT * FROM students WHERE name LIKE ? OR email LIKE ? OR program LIKE ? " +
                "ORDER BY created_at DESC";

        try (Connection conn = DatabaseConfig.getConnection();
                PreparedStatement stmt = conn.prepareStatement(sql)) {

            String searchPattern = "%" + keyword + "%";
            stmt.setString(1, searchPattern);
            stmt.setString(2, searchPattern);
            stmt.setString(3, searchPattern);

            ResultSet rs = stmt.executeQuery();

            while (rs.next()) {
                students.add(extractStudentFromResultSet(rs));
            }

        } catch (SQLException e) {
            System.err.println("Error searching students: " + e.getMessage());
            e.printStackTrace();
        }

        return students;
    }

    /**
     * Get students by program
     * 
     * @param program Program name
     * @return List of students in the program
     */
    public List<Student> getStudentsByProgram(String program) {
        List<Student> students = new ArrayList<>();
        String sql = "SELECT * FROM students WHERE program = ? ORDER BY year, name";

        try (Connection conn = DatabaseConfig.getConnection();
                PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setString(1, program);
            ResultSet rs = stmt.executeQuery();

            while (rs.next()) {
                students.add(extractStudentFromResultSet(rs));
            }

        } catch (SQLException e) {
            System.err.println("Error getting students by program: " + e.getMessage());
            e.printStackTrace();
        }

        return students;
    }

    /**
     * Get students by department
     * 
     * @param departmentId Department ID
     * @return List of students in the department
     */
    public List<Student> getStudentsByDepartment(int departmentId) {
        List<Student> students = new ArrayList<>();
        String sql = "SELECT * FROM students WHERE department_id = ? ORDER BY year, name";

        try (Connection conn = DatabaseConfig.getConnection();
                PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, departmentId);
            ResultSet rs = stmt.executeQuery();

            while (rs.next()) {
                students.add(extractStudentFromResultSet(rs));
            }

        } catch (SQLException e) {
            System.err.println("Error getting students by department: " + e.getMessage());
            e.printStackTrace();
        }

        return students;
    }

    /**
     * Get total student count
     * 
     * @return Total number of students
     */
    public int getTotalStudentCount() {
        String sql = "SELECT COUNT(*) as total FROM students WHERE status = 'Active'";

        try (Connection conn = DatabaseConfig.getConnection();
                Statement stmt = conn.createStatement();
                ResultSet rs = stmt.executeQuery(sql)) {

            if (rs.next()) {
                return rs.getInt("total");
            }

        } catch (SQLException e) {
            System.err.println("Error getting student count: " + e.getMessage());
            e.printStackTrace();
        }

        return 0;
    }

    /**
     * Get student count by year
     * 
     * @return Map of year to student count
     */
    public java.util.Map<Integer, Integer> getStudentCountByYear() {
        java.util.Map<Integer, Integer> yearCounts = new java.util.HashMap<>();
        String sql = "SELECT year, COUNT(*) as count FROM students WHERE status = 'Active' GROUP BY year ORDER BY year";

        try (Connection conn = DatabaseConfig.getConnection();
                Statement stmt = conn.createStatement();
                ResultSet rs = stmt.executeQuery(sql)) {

            while (rs.next()) {
                yearCounts.put(rs.getInt("year"), rs.getInt("count"));
            }

        } catch (SQLException e) {
            System.err.println("Error getting student count by year: " + e.getMessage());
            e.printStackTrace();
        }

        return yearCounts;
    }

    /**
     * Get student count by program
     * 
     * @return Map of program to student count
     */
    public java.util.Map<String, Integer> getStudentCountByProgram() {
        java.util.Map<String, Integer> programCounts = new java.util.HashMap<>();
        String sql = "SELECT program, COUNT(*) as count FROM students WHERE status = 'Active' GROUP BY program ORDER BY count DESC";

        try (Connection conn = DatabaseConfig.getConnection();
                Statement stmt = conn.createStatement();
                ResultSet rs = stmt.executeQuery(sql)) {

            while (rs.next()) {
                programCounts.put(rs.getString("program"), rs.getInt("count"));
            }

        } catch (SQLException e) {
            System.err.println("Error getting student count by program: " + e.getMessage());
            e.printStackTrace();
        }

        return programCounts;
    }

    /**
     * Get student count by status
     * 
     * @return Map of status to student count
     */
    public java.util.Map<String, Integer> getStudentCountByStatus() {
        java.util.Map<String, Integer> statusCounts = new java.util.HashMap<>();
        String sql = "SELECT status, COUNT(*) as count FROM students GROUP BY status";

        try (Connection conn = DatabaseConfig.getConnection();
                Statement stmt = conn.createStatement();
                ResultSet rs = stmt.executeQuery(sql)) {

            while (rs.next()) {
                statusCounts.put(rs.getString("status"), rs.getInt("count"));
            }

        } catch (SQLException e) {
            System.err.println("Error getting student count by status: " + e.getMessage());
            e.printStackTrace();
        }

        return statusCounts;
    }

    /**
     * Get recently enrolled students
     * 
     * @param limit Number of students to retrieve
     * @return List of recently enrolled students
     */
    public List<Student> getRecentlyEnrolledStudents(int limit) {
        List<Student> students = new ArrayList<>();
        String sql = "SELECT * FROM students WHERE status = 'Active' ORDER BY enrollment_date DESC LIMIT ?";

        try (Connection conn = DatabaseConfig.getConnection();
                PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, limit);
            ResultSet rs = stmt.executeQuery();

            while (rs.next()) {
                students.add(extractStudentFromResultSet(rs));
            }

        } catch (SQLException e) {
            System.err.println("Error getting recently enrolled students: " + e.getMessage());
            e.printStackTrace();
        }

        return students;
    }

    /**
     * Check if email already exists
     * 
     * @param email Email to check
     * @return true if exists, false otherwise
     */
    private boolean isEmailExists(String email) {
        String sql = "SELECT COUNT(*) as count FROM students WHERE email = ?";

        try (Connection conn = DatabaseConfig.getConnection();
                PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setString(1, email.trim());
            ResultSet rs = stmt.executeQuery();

            if (rs.next()) {
                return rs.getInt("count") > 0;
            }

        } catch (SQLException e) {
            System.err.println("Error checking email: " + e.getMessage());
            e.printStackTrace();
        }

        return false;
    }

    /**
     * Validate student login
     * 
     * @param email    Student email
     * @param password Student password
     * @return Student object if valid, null otherwise
     */
    public Student validateStudent(String email, String password) {
        String sql = "SELECT * FROM students WHERE email = ? AND password = ?";

        try (Connection conn = DatabaseConfig.getConnection();
                PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setString(1, email);
            stmt.setString(2, password);

            ResultSet rs = stmt.executeQuery();

            if (rs.next()) {
                return extractStudentFromResultSet(rs);
            }

        } catch (SQLException e) {
            System.err.println("Error validating student: " + e.getMessage());
            e.printStackTrace();
        }

        return null;
    }

    /**
     * Extract Student object from ResultSet
     * 
     * @param rs ResultSet
     * @return Student object
     * @throws SQLException if error occurs
     */

    private Student extractStudentFromResultSet(ResultSet rs) throws SQLException {
        Student student = new Student();
        student.setStudentId(rs.getInt("student_id"));
        student.setName(rs.getString("name"));
        student.setEmail(rs.getString("email"));
        student.setPhone(rs.getString("phone"));
        student.setProgram(rs.getString("program"));
        student.setYear(rs.getInt("year"));
        student.setEnrollmentDate(rs.getDate("enrollment_date"));
        student.setStatus(rs.getString("status"));
        student.setCreatedBy((Integer) rs.getObject("created_by"));
        student.setCreatedAt(rs.getTimestamp("created_at"));
        student.setUpdatedAt(rs.getTimestamp("updated_at"));
        student.setDepartmentId((Integer) rs.getObject("department_id"));
        return student;
    }
}
