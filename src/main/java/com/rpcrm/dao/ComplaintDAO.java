package com.rpcrm.dao;

import com.rpcrm.config.DatabaseConfig;
import com.rpcrm.model.Complaint;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

/**
 * ComplaintDAO - Data Access Object for Student Complaints/Support
 */
public class ComplaintDAO {

    public boolean addComplaint(Complaint complaint) {
        String sql = "INSERT INTO complaints (student_id, category, subject, description, priority, status) " +
                "VALUES (?, ?, ?, ?, ?, ?)";

        try (Connection conn = DatabaseConfig.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, complaint.getStudentId());
            stmt.setString(2, complaint.getCategory());
            stmt.setString(3, complaint.getSubject().trim());
            stmt.setString(4, complaint.getDescription().trim());
            stmt.setString(5, complaint.getPriority() != null ? complaint.getPriority() : "Medium");
            stmt.setString(6, "Open");

            return stmt.executeUpdate() > 0;

        } catch (SQLException e) {
            System.err.println("Error adding complaint: " + e.getMessage());
            e.printStackTrace();
            return false;
        }
    }

    public List<Complaint> getAllComplaints() {
        List<Complaint> list = new ArrayList<>();
        String sql = "SELECT c.*, s.name as student_name, u.username as assigned_to_name " +
                "FROM complaints c " +
                "LEFT JOIN students s ON c.student_id = s.student_id " +
                "LEFT JOIN users u ON c.assigned_to = u.user_id " +
                "ORDER BY c.created_at DESC";

        try (Connection conn = DatabaseConfig.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {

            while (rs.next()) {
                list.add(extractFromResultSet(rs));
            }

        } catch (SQLException e) {
            System.err.println("Error getting complaints: " + e.getMessage());
            e.printStackTrace();
        }

        return list;
    }

    public List<Complaint> getComplaintsByStatus(String status) {
        List<Complaint> list = new ArrayList<>();
        String sql = "SELECT c.*, s.name as student_name, u.username as assigned_to_name " +
                "FROM complaints c " +
                "LEFT JOIN students s ON c.student_id = s.student_id " +
                "LEFT JOIN users u ON c.assigned_to = u.user_id " +
                "WHERE c.status = ? ORDER BY c.created_at DESC";

        try (Connection conn = DatabaseConfig.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setString(1, status);
            ResultSet rs = stmt.executeQuery();

            while (rs.next()) {
                list.add(extractFromResultSet(rs));
            }

        } catch (SQLException e) {
            System.err.println("Error getting complaints by status: " + e.getMessage());
            e.printStackTrace();
        }

        return list;
    }

    public List<Complaint> getComplaintsByStudent(int studentId) {
        List<Complaint> list = new ArrayList<>();
        String sql = "SELECT c.*, s.name as student_name, u.username as assigned_to_name " +
                "FROM complaints c " +
                "LEFT JOIN students s ON c.student_id = s.student_id " +
                "LEFT JOIN users u ON c.assigned_to = u.user_id " +
                "WHERE c.student_id = ? ORDER BY c.created_at DESC";

        try (Connection conn = DatabaseConfig.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, studentId);
            ResultSet rs = stmt.executeQuery();

            while (rs.next()) {
                list.add(extractFromResultSet(rs));
            }

        } catch (SQLException e) {
            System.err.println("Error getting complaints by student: " + e.getMessage());
            e.printStackTrace();
        }

        return list;
    }

    public Complaint getComplaintById(int complaintId) {
        String sql = "SELECT c.*, s.name as student_name, u.username as assigned_to_name " +
                "FROM complaints c " +
                "LEFT JOIN students s ON c.student_id = s.student_id " +
                "LEFT JOIN users u ON c.assigned_to = u.user_id " +
                "WHERE c.complaint_id = ?";

        try (Connection conn = DatabaseConfig.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, complaintId);
            ResultSet rs = stmt.executeQuery();

            if (rs.next()) {
                return extractFromResultSet(rs);
            }

        } catch (SQLException e) {
            System.err.println("Error getting complaint: " + e.getMessage());
            e.printStackTrace();
        }

        return null;
    }

    public boolean updateComplaint(Complaint complaint) {
        String sql = "UPDATE complaints SET category = ?, subject = ?, description = ?, priority = ?, " +
                "status = ?, assigned_to = ?, resolution = ?, " +
                "resolved_at = CASE WHEN ? = 'Resolved' AND resolved_at IS NULL THEN NOW() ELSE resolved_at END " +
                "WHERE complaint_id = ?";

        try (Connection conn = DatabaseConfig.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setString(1, complaint.getCategory());
            stmt.setString(2, complaint.getSubject().trim());
            stmt.setString(3, complaint.getDescription().trim());
            stmt.setString(4, complaint.getPriority());
            stmt.setString(5, complaint.getStatus());
            stmt.setObject(6, complaint.getAssignedTo());
            stmt.setString(7, complaint.getResolution());
            stmt.setString(8, complaint.getStatus());
            stmt.setInt(9, complaint.getComplaintId());

            return stmt.executeUpdate() > 0;

        } catch (SQLException e) {
            System.err.println("Error updating complaint: " + e.getMessage());
            e.printStackTrace();
            return false;
        }
    }

    public boolean deleteComplaint(int complaintId) {
        String sql = "DELETE FROM complaints WHERE complaint_id = ?";

        try (Connection conn = DatabaseConfig.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, complaintId);
            return stmt.executeUpdate() > 0;

        } catch (SQLException e) {
            System.err.println("Error deleting complaint: " + e.getMessage());
            e.printStackTrace();
            return false;
        }
    }

    public int getOpenComplaintsCount() {
        String sql = "SELECT COUNT(*) as total FROM complaints WHERE status IN ('Open', 'In Progress')";

        try (Connection conn = DatabaseConfig.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {

            if (rs.next()) {
                return rs.getInt("total");
            }

        } catch (SQLException e) {
            System.err.println("Error getting open complaints count: " + e.getMessage());
            e.printStackTrace();
        }

        return 0;
    }

    private Complaint extractFromResultSet(ResultSet rs) throws SQLException {
        Complaint c = new Complaint();
        c.setComplaintId(rs.getInt("complaint_id"));
        c.setStudentId(rs.getInt("student_id"));
        c.setStudentName(rs.getString("student_name"));
        c.setCategory(rs.getString("category"));
        c.setSubject(rs.getString("subject"));
        c.setDescription(rs.getString("description"));
        c.setPriority(rs.getString("priority"));
        c.setStatus(rs.getString("status"));
        c.setAssignedTo((Integer) rs.getObject("assigned_to"));
        c.setAssignedToName(rs.getString("assigned_to_name"));
        c.setResolution(rs.getString("resolution"));
        c.setCreatedAt(rs.getTimestamp("created_at"));
        c.setUpdatedAt(rs.getTimestamp("updated_at"));
        c.setResolvedAt(rs.getTimestamp("resolved_at"));
        return c;
    }
}
