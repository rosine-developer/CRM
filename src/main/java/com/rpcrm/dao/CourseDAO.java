package com.rpcrm.dao;

import com.rpcrm.config.DatabaseConfig;
import com.rpcrm.model.Course;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

/**
 * CourseDAO - Data Access Object for Course and Enrollment operations
 */
public class CourseDAO {

    public boolean addCourse(Course course) {
        String sql = "INSERT INTO courses (course_code, course_name, department_id, credits, semester, academic_year, instructor, max_students, status) " +
                "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)";

        try (Connection conn = DatabaseConfig.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setString(1, course.getCourseCode().trim());
            stmt.setString(2, course.getCourseName().trim());
            stmt.setObject(3, course.getDepartmentId());
            stmt.setInt(4, course.getCredits());
            stmt.setString(5, course.getSemester());
            stmt.setString(6, course.getAcademicYear().trim());
            stmt.setString(7, course.getInstructor() != null ? course.getInstructor().trim() : null);
            stmt.setInt(8, course.getMaxStudents() > 0 ? course.getMaxStudents() : 50);
            stmt.setString(9, course.getStatus() != null ? course.getStatus() : "Active");

            return stmt.executeUpdate() > 0;

        } catch (SQLException e) {
            System.err.println("Error adding course: " + e.getMessage());
            e.printStackTrace();
            return false;
        }
    }

    public List<Course> getAllCourses() {
        List<Course> list = new ArrayList<>();
        String sql = "SELECT c.*, d.department_name, " +
                "(SELECT COUNT(*) FROM student_courses sc WHERE sc.course_id = c.course_id AND sc.status = 'Enrolled') as enrolled_count " +
                "FROM courses c " +
                "LEFT JOIN departments d ON c.department_id = d.department_id " +
                "ORDER BY c.course_code";

        try (Connection conn = DatabaseConfig.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {

            while (rs.next()) {
                list.add(extractFromResultSet(rs));
            }

        } catch (SQLException e) {
            System.err.println("Error getting courses: " + e.getMessage());
            e.printStackTrace();
        }

        return list;
    }

    public Course getCourseById(int courseId) {
        String sql = "SELECT c.*, d.department_name, " +
                "(SELECT COUNT(*) FROM student_courses sc WHERE sc.course_id = c.course_id AND sc.status = 'Enrolled') as enrolled_count " +
                "FROM courses c " +
                "LEFT JOIN departments d ON c.department_id = d.department_id " +
                "WHERE c.course_id = ?";

        try (Connection conn = DatabaseConfig.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, courseId);
            ResultSet rs = stmt.executeQuery();

            if (rs.next()) {
                return extractFromResultSet(rs);
            }

        } catch (SQLException e) {
            System.err.println("Error getting course: " + e.getMessage());
            e.printStackTrace();
        }

        return null;
    }

    public boolean updateCourse(Course course) {
        String sql = "UPDATE courses SET course_code = ?, course_name = ?, department_id = ?, credits = ?, " +
                "semester = ?, academic_year = ?, instructor = ?, max_students = ?, status = ? WHERE course_id = ?";

        try (Connection conn = DatabaseConfig.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setString(1, course.getCourseCode().trim());
            stmt.setString(2, course.getCourseName().trim());
            stmt.setObject(3, course.getDepartmentId());
            stmt.setInt(4, course.getCredits());
            stmt.setString(5, course.getSemester());
            stmt.setString(6, course.getAcademicYear().trim());
            stmt.setString(7, course.getInstructor() != null ? course.getInstructor().trim() : null);
            stmt.setInt(8, course.getMaxStudents());
            stmt.setString(9, course.getStatus());
            stmt.setInt(10, course.getCourseId());

            return stmt.executeUpdate() > 0;

        } catch (SQLException e) {
            System.err.println("Error updating course: " + e.getMessage());
            e.printStackTrace();
            return false;
        }
    }

    public boolean deleteCourse(int courseId) {
        String sql = "DELETE FROM courses WHERE course_id = ?";

        try (Connection conn = DatabaseConfig.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, courseId);
            return stmt.executeUpdate() > 0;

        } catch (SQLException e) {
            System.err.println("Error deleting course: " + e.getMessage());
            e.printStackTrace();
            return false;
        }
    }

    public boolean enrollStudent(int studentId, int courseId) {
        String sql = "INSERT INTO student_courses (student_id, course_id, enrolled_date, status) VALUES (?, ?, CURDATE(), 'Enrolled')";

        try (Connection conn = DatabaseConfig.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, studentId);
            stmt.setInt(2, courseId);

            return stmt.executeUpdate() > 0;

        } catch (SQLException e) {
            System.err.println("Error enrolling student: " + e.getMessage());
            e.printStackTrace();
            return false;
        }
    }

    public boolean dropStudent(int studentId, int courseId) {
        String sql = "UPDATE student_courses SET status = 'Dropped' WHERE student_id = ? AND course_id = ?";

        try (Connection conn = DatabaseConfig.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, studentId);
            stmt.setInt(2, courseId);

            return stmt.executeUpdate() > 0;

        } catch (SQLException e) {
            System.err.println("Error dropping student: " + e.getMessage());
            e.printStackTrace();
            return false;
        }
    }

    public List<Course> getCoursesByStudent(int studentId) {
        List<Course> list = new ArrayList<>();
        String sql = "SELECT c.*, d.department_name, sc.status as enrollment_status, sc.grade, " +
                "(SELECT COUNT(*) FROM student_courses sc2 WHERE sc2.course_id = c.course_id AND sc2.status = 'Enrolled') as enrolled_count " +
                "FROM courses c " +
                "JOIN student_courses sc ON c.course_id = sc.course_id " +
                "LEFT JOIN departments d ON c.department_id = d.department_id " +
                "WHERE sc.student_id = ? ORDER BY c.course_code";

        try (Connection conn = DatabaseConfig.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, studentId);
            ResultSet rs = stmt.executeQuery();

            while (rs.next()) {
                list.add(extractFromResultSet(rs));
            }

        } catch (SQLException e) {
            System.err.println("Error getting courses by student: " + e.getMessage());
            e.printStackTrace();
        }

        return list;
    }

    public int getTotalCourseCount() {
        String sql = "SELECT COUNT(*) as total FROM courses WHERE status = 'Active'";

        try (Connection conn = DatabaseConfig.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {

            if (rs.next()) {
                return rs.getInt("total");
            }

        } catch (SQLException e) {
            System.err.println("Error getting course count: " + e.getMessage());
            e.printStackTrace();
        }

        return 0;
    }

    private Course extractFromResultSet(ResultSet rs) throws SQLException {
        Course course = new Course();
        course.setCourseId(rs.getInt("course_id"));
        course.setCourseCode(rs.getString("course_code"));
        course.setCourseName(rs.getString("course_name"));
        course.setDepartmentId((Integer) rs.getObject("department_id"));
        course.setCredits(rs.getInt("credits"));
        course.setSemester(rs.getString("semester"));
        course.setAcademicYear(rs.getString("academic_year"));
        course.setInstructor(rs.getString("instructor"));
        course.setMaxStudents(rs.getInt("max_students"));
        course.setStatus(rs.getString("status"));
        course.setCreatedAt(rs.getTimestamp("created_at"));

        try {
            course.setDepartmentName(rs.getString("department_name"));
        } catch (SQLException e) { /* column may not exist */ }

        try {
            course.setEnrolledCount(rs.getInt("enrolled_count"));
        } catch (SQLException e) { /* column may not exist */ }

        return course;
    }
}
