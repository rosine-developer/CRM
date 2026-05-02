package com.rpcrm.dao;

import com.rpcrm.config.DatabaseConfig;
import com.rpcrm.model.Communication;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

/**
 * CommunicationDAO - Data Access Object for Communication operations
 */
public class CommunicationDAO {

    public boolean addCommunication(Communication comm) {
        String sql = "INSERT INTO communications (subject, message, comm_type, target_audience, target_id, sent_by, status) " +
                "VALUES (?, ?, ?, ?, ?, ?, ?)";

        try (Connection conn = DatabaseConfig.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setString(1, comm.getSubject().trim());
            stmt.setString(2, comm.getMessage().trim());
            stmt.setString(3, comm.getCommType());
            stmt.setString(4, comm.getTargetAudience());
            stmt.setObject(5, comm.getTargetId());
            stmt.setObject(6, comm.getSentBy());
            stmt.setString(7, comm.getStatus() != null ? comm.getStatus() : "Sent");

            return stmt.executeUpdate() > 0;

        } catch (SQLException e) {
            System.err.println("Error adding communication: " + e.getMessage());
            e.printStackTrace();
            return false;
        }
    }

    public List<Communication> getAllCommunications() {
        List<Communication> list = new ArrayList<>();
        String sql = "SELECT * FROM communications ORDER BY sent_at DESC";

        try (Connection conn = DatabaseConfig.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {

            while (rs.next()) {
                list.add(extractFromResultSet(rs));
            }

        } catch (SQLException e) {
            System.err.println("Error getting communications: " + e.getMessage());
            e.printStackTrace();
        }

        return list;
    }

    public List<Communication> getCommunicationsByType(String type) {
        List<Communication> list = new ArrayList<>();
        String sql = "SELECT * FROM communications WHERE comm_type = ? ORDER BY sent_at DESC";

        try (Connection conn = DatabaseConfig.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setString(1, type);
            ResultSet rs = stmt.executeQuery();

            while (rs.next()) {
                list.add(extractFromResultSet(rs));
            }

        } catch (SQLException e) {
            System.err.println("Error getting communications by type: " + e.getMessage());
            e.printStackTrace();
        }

        return list;
    }

    public Communication getCommunicationById(int commId) {
        String sql = "SELECT * FROM communications WHERE comm_id = ?";

        try (Connection conn = DatabaseConfig.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, commId);
            ResultSet rs = stmt.executeQuery();

            if (rs.next()) {
                return extractFromResultSet(rs);
            }

        } catch (SQLException e) {
            System.err.println("Error getting communication: " + e.getMessage());
            e.printStackTrace();
        }

        return null;
    }

    public boolean deleteCommunication(int commId) {
        String sql = "DELETE FROM communications WHERE comm_id = ?";

        try (Connection conn = DatabaseConfig.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, commId);
            return stmt.executeUpdate() > 0;

        } catch (SQLException e) {
            System.err.println("Error deleting communication: " + e.getMessage());
            e.printStackTrace();
            return false;
        }
    }

    public int getTotalCount() {
        String sql = "SELECT COUNT(*) as total FROM communications";

        try (Connection conn = DatabaseConfig.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {

            if (rs.next()) {
                return rs.getInt("total");
            }

        } catch (SQLException e) {
            System.err.println("Error getting communication count: " + e.getMessage());
            e.printStackTrace();
        }

        return 0;
    }

    private Communication extractFromResultSet(ResultSet rs) throws SQLException {
        Communication comm = new Communication();
        comm.setCommId(rs.getInt("comm_id"));
        comm.setSubject(rs.getString("subject"));
        comm.setMessage(rs.getString("message"));
        comm.setCommType(rs.getString("comm_type"));
        comm.setTargetAudience(rs.getString("target_audience"));
        comm.setTargetId((Integer) rs.getObject("target_id"));
        comm.setSentBy((Integer) rs.getObject("sent_by"));
        comm.setSentAt(rs.getTimestamp("sent_at"));
        comm.setStatus(rs.getString("status"));
        return comm;
    }
}
