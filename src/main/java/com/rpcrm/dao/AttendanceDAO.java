package com.rpcrm.dao;

import com.rpcrm.config.DatabaseConfig;
import com.rpcrm.model.Attendance;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

/**
 * AttendanceDAO - Data Access Object for Attendance operations
 */
public class AttendanceDAO {

    public boolean addAttendance(Attendance attendance) {
        String sql = "INSERT INTO attendance (student_id, course_id, attendance_date, status, remarks, recorded_by) " +
                "VALUES (?, ?, ?, ?, ?, ?) ON DUPLICATE KEY UPDATE status = VALUES(status), remarks = VALUES(remarks)";

        try (Connection conn = DatabaseConfig.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, attendance.getStudentId());
            stmt.setInt(2, attendance.getCourseId());
            stmt.setDate(3, attendance.getAttendanceDate());
            stmt.setString(4, attendance.getStatus());
            stmt.setString(5, attendance.getRemarks());
            stmt.setObject(6, attendance.getRecordedBy());

            return stmt.executeUpdate() > 0;

        } catch (SQLException e) {
            System.err.println("Error adding attendance: " + e.getMessage());
            e.printStackTrace();
            return false;
        }
    }

    public List<Attendance> getAttendanceByCourse(int courseId) {
        List<Attendance> list = new ArrayList<>();
        String sql = "SELECT a.*, s.name as student_name, c.course_code, c.course_name " +
                "FROM attendance a " +
                "JOIN students s ON a.student_id = s.student_id " +
                "JOIN courses c ON a.course_id = c.course_id " +
                "WHERE a.course_id = ? ORDER BY a.attendance_date DESC, s.name";

        try (Connection conn = DatabaseConfig.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, courseId);
            ResultSet rs = stmt.executeQuery();

            while (rs.next()) {
                list.add(extractFromResultSet(rs));
            }

        } catch (SQLException e) {
            System.err.println("Error getting attendance by course: " + e.getMessage());
            e.printStackTrace();
        }

        return list;
    }

    public List<Attendance> getAttendanceByStudent(int studentId) {
        List<Attendance> list = new ArrayList<>();
        String sql = "SELECT a.*, s.name as student_name, c.course_code, c.course_name " +
                "FROM attendance a " +
                "JOIN students s ON a.student_id = s.student_id " +
                "JOIN courses c ON a.course_id = c.course_id " +
                "WHERE a.student_id = ? ORDER BY a.attendance_date DESC";

        try (Connection conn = DatabaseConfig.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, studentId);
            ResultSet rs = stmt.executeQuery();

            while (rs.next()) {
                list.add(extractFromResultSet(rs));
            }

        } catch (SQLException e) {
            System.err.println("Error getting attendance by student: " + e.getMessage());
            e.printStackTrace();
        }

        return list;
    }

    public List<Attendance> getAttendanceByCourseAndDate(int courseId, Date date) {
        List<Attendance> list = new ArrayList<>();
        String sql = "SELECT a.*, s.name as student_name, c.course_code, c.course_name " +
                "FROM attendance a " +
                "JOIN students s ON a.student_id = s.student_id " +
                "JOIN courses c ON a.course_id = c.course_id " +
                "WHERE a.course_id = ? AND a.attendance_date = ? ORDER BY s.name";

        try (Connection conn = DatabaseConfig.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, courseId);
            stmt.setDate(2, date);
            ResultSet rs = stmt.executeQuery();

            while (rs.next()) {
                list.add(extractFromResultSet(rs));
            }

        } catch (SQLException e) {
            System.err.println("Error getting attendance: " + e.getMessage());
            e.printStackTrace();
        }

        return list;
    }

    public List<Attendance> getAllAttendance() {
        List<Attendance> list = new ArrayList<>();
        String sql = "SELECT a.*, s.name as student_name, c.course_code, c.course_name " +
                "FROM attendance a " +
                "JOIN students s ON a.student_id = s.student_id " +
                "JOIN courses c ON a.course_id = c.course_id " +
                "ORDER BY a.attendance_date DESC, c.course_code, s.name";

        try (Connection conn = DatabaseConfig.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {

            while (rs.next()) {
                list.add(extractFromResultSet(rs));
            }

        } catch (SQLException e) {
            System.err.println("Error getting all attendance: " + e.getMessage());
            e.printStackTrace();
        }

        return list;
    }

    public boolean deleteAttendance(int attendanceId) {
        String sql = "DELETE FROM attendance WHERE attendance_id = ?";

        try (Connection conn = DatabaseConfig.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, attendanceId);
            return stmt.executeUpdate() > 0;

        } catch (SQLException e) {
            System.err.println("Error deleting attendance: " + e.getMessage());
            e.printStackTrace();
            return false;
        }
    }

    private Attendance extractFromResultSet(ResultSet rs) throws SQLException {
        Attendance a = new Attendance();
        a.setAttendanceId(rs.getInt("attendance_id"));
        a.setStudentId(rs.getInt("student_id"));
        a.setStudentName(rs.getString("student_name"));
        a.setCourseId(rs.getInt("course_id"));
        a.setCourseCode(rs.getString("course_code"));
        a.setCourseName(rs.getString("course_name"));
        a.setAttendanceDate(rs.getDate("attendance_date"));
        a.setStatus(rs.getString("status"));
        a.setRemarks(rs.getString("remarks"));
        a.setRecordedBy((Integer) rs.getObject("recorded_by"));
        a.setRecordedAt(rs.getTimestamp("recorded_at"));
        return a;
    }
}
