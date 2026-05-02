package com.rpcrm.dao;

import com.rpcrm.config.DatabaseConfig;
import com.rpcrm.model.Applicant;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

/**
 * ApplicantDAO - Data Access Object for Applicant operations
 * Handles all database operations for applicant management with workflow
 */
public class ApplicantDAO {

    /**
     * Add new applicant
     * 
     * @param applicant Applicant object
     * @return true if successful, false otherwise
     */
    public boolean addApplicant(Applicant applicant) {
        // Check for duplicate email
        if (isEmailExists(applicant.getEmail())) {
            System.err.println("Applicant with email " + applicant.getEmail() + " already exists");
            return false;
        }

        String sql = "INSERT INTO applicants (name, email, phone, program, status, application_date) " +
                "VALUES (?, ?, ?, ?, ?, ?)";

        try (Connection conn = DatabaseConfig.getConnection();
                PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setString(1, applicant.getName().trim());
            stmt.setString(2, applicant.getEmail().trim());
            stmt.setString(3, applicant.getPhone() != null ? applicant.getPhone().trim() : null);
            stmt.setString(4, applicant.getProgram().trim());
            stmt.setString(5, applicant.getStatus() != null ? applicant.getStatus() : "Pending");
            stmt.setDate(6, applicant.getApplicationDate());

            int rowsAffected = stmt.executeUpdate();
            return rowsAffected > 0;

        } catch (SQLException e) {
            System.err.println("Error adding applicant: " + e.getMessage());
            e.printStackTrace();
            return false;
        }
    }

    /**
     * Get applicant by ID
     * 
     * @param applicantId Applicant ID
     * @return Applicant object or null
     */
    public Applicant getApplicantById(int applicantId) {
        String sql = "SELECT * FROM applicants WHERE applicant_id = ?";

        try (Connection conn = DatabaseConfig.getConnection();
                PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, applicantId);
            ResultSet rs = stmt.executeQuery();

            if (rs.next()) {
                return extractApplicantFromResultSet(rs);
            }

        } catch (SQLException e) {
            System.err.println("Error getting applicant: " + e.getMessage());
            e.printStackTrace();
        }

        return null;
    }

    /**
     * Get all applicants
     * 
     * @return List of all applicants
     */
    public List<Applicant> getAllApplicants() {
        List<Applicant> applicants = new ArrayList<>();
        String sql = "SELECT * FROM applicants ORDER BY application_date DESC";

        try (Connection conn = DatabaseConfig.getConnection();
                Statement stmt = conn.createStatement();
                ResultSet rs = stmt.executeQuery(sql)) {

            while (rs.next()) {
                applicants.add(extractApplicantFromResultSet(rs));
            }

        } catch (SQLException e) {
            System.err.println("Error getting all applicants: " + e.getMessage());
            e.printStackTrace();
        }

        return applicants;
    }

    /**
     * Update applicant information
     * 
     * @param applicant Applicant object with updated data
     * @return true if successful, false otherwise
     */
    public boolean updateApplicant(Applicant applicant) {
        String sql = "UPDATE applicants SET name = ?, email = ?, phone = ?, program = ?, " +
                "status = ?, application_date = ? WHERE applicant_id = ?";

        try (Connection conn = DatabaseConfig.getConnection();
                PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setString(1, applicant.getName().trim());
            stmt.setString(2, applicant.getEmail().trim());
            stmt.setString(3, applicant.getPhone() != null ? applicant.getPhone().trim() : null);
            stmt.setString(4, applicant.getProgram().trim());
            stmt.setString(5, applicant.getStatus());
            stmt.setDate(6, applicant.getApplicationDate());
            stmt.setInt(7, applicant.getApplicantId());

            int rowsAffected = stmt.executeUpdate();
            return rowsAffected > 0;

        } catch (SQLException e) {
            System.err.println("Error updating applicant: " + e.getMessage());
            e.printStackTrace();
            return false;
        }
    }

    /**
     * Delete applicant
     * 
     * @param applicantId Applicant ID
     * @return true if successful, false otherwise
     */
    public boolean deleteApplicant(int applicantId) {
        String sql = "DELETE FROM applicants WHERE applicant_id = ?";

        try (Connection conn = DatabaseConfig.getConnection();
                PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, applicantId);
            int rowsAffected = stmt.executeUpdate();
            return rowsAffected > 0;

        } catch (SQLException e) {
            System.err.println("Error deleting applicant: " + e.getMessage());
            e.printStackTrace();
            return false;
        }
    }

    /**
     * Approve applicant - Change status to Approved
     * 
     * @param applicantId Applicant ID
     * @param reviewedBy  User ID who approved
     * @return true if successful, false otherwise
     */
    public boolean approveApplicant(int applicantId, int reviewedBy) {
        String sql = "UPDATE applicants SET status = 'Approved', reviewed_by = ?, reviewed_at = NOW() " +
                "WHERE applicant_id = ?";

        try (Connection conn = DatabaseConfig.getConnection();
                PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, reviewedBy);
            stmt.setInt(2, applicantId);

            int rowsAffected = stmt.executeUpdate();
            return rowsAffected > 0;

        } catch (SQLException e) {
            System.err.println("Error approving applicant: " + e.getMessage());
            e.printStackTrace();
            return false;
        }
    }

    /**
     * Reject applicant - Change status to Rejected
     * 
     * @param applicantId Applicant ID
     * @param reviewedBy  User ID who rejected
     * @return true if successful, false otherwise
     */
    public boolean rejectApplicant(int applicantId, int reviewedBy) {
        String sql = "UPDATE applicants SET status = 'Rejected', reviewed_by = ?, reviewed_at = NOW() " +
                "WHERE applicant_id = ?";

        try (Connection conn = DatabaseConfig.getConnection();
                PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, reviewedBy);
            stmt.setInt(2, applicantId);

            int rowsAffected = stmt.executeUpdate();
            return rowsAffected > 0;

        } catch (SQLException e) {
            System.err.println("Error rejecting applicant: " + e.getMessage());
            e.printStackTrace();
            return false;
        }
    }

    /**
     * Get pending applicants
     * 
     * @return List of pending applicants
     */
    public List<Applicant> getPendingApplicants() {
        List<Applicant> applicants = new ArrayList<>();
        String sql = "SELECT * FROM applicants WHERE status = 'Pending' ORDER BY application_date ASC";

        try (Connection conn = DatabaseConfig.getConnection();
                Statement stmt = conn.createStatement();
                ResultSet rs = stmt.executeQuery(sql)) {

            while (rs.next()) {
                applicants.add(extractApplicantFromResultSet(rs));
            }

        } catch (SQLException e) {
            System.err.println("Error getting pending applicants: " + e.getMessage());
            e.printStackTrace();
        }

        return applicants;
    }

    /**
     * Get applicants by status
     * 
     * @param status Status (Pending, Approved, Rejected)
     * @return List of applicants with the specified status
     */
    public List<Applicant> getApplicantsByStatus(String status) {
        List<Applicant> applicants = new ArrayList<>();
        String sql = "SELECT * FROM applicants WHERE status = ? ORDER BY application_date DESC";

        try (Connection conn = DatabaseConfig.getConnection();
                PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setString(1, status);
            ResultSet rs = stmt.executeQuery();

            while (rs.next()) {
                applicants.add(extractApplicantFromResultSet(rs));
            }

        } catch (SQLException e) {
            System.err.println("Error getting applicants by status: " + e.getMessage());
            e.printStackTrace();
        }

        return applicants;
    }

    /**
     * Get pending applicant count
     * 
     * @return Number of pending applicants
     */
    public int getPendingApplicantCount() {
        String sql = "SELECT COUNT(*) as total FROM applicants WHERE status = 'Pending'";

        try (Connection conn = DatabaseConfig.getConnection();
                Statement stmt = conn.createStatement();
                ResultSet rs = stmt.executeQuery(sql)) {

            if (rs.next()) {
                return rs.getInt("total");
            }

        } catch (SQLException e) {
            System.err.println("Error getting pending applicant count: " + e.getMessage());
            e.printStackTrace();
        }

        return 0;
    }

    /**
     * Check if email already exists
     * 
     * @param email Email to check
     * @return true if exists, false otherwise
     */
    private boolean isEmailExists(String email) {
        String sql = "SELECT COUNT(*) as count FROM applicants WHERE email = ?";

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
     * Extract Applicant object from ResultSet
     * 
     * @param rs ResultSet
     * @return Applicant object
     * @throws SQLException if error occurs
     */
    private Applicant extractApplicantFromResultSet(ResultSet rs) throws SQLException {
        Applicant applicant = new Applicant();
        applicant.setApplicantId(rs.getInt("applicant_id"));
        applicant.setName(rs.getString("name"));
        applicant.setEmail(rs.getString("email"));
        applicant.setPhone(rs.getString("phone"));
        applicant.setProgram(rs.getString("program"));
        applicant.setStatus(rs.getString("status"));
        applicant.setApplicationDate(rs.getDate("application_date"));
        applicant.setReviewedBy((Integer) rs.getObject("reviewed_by"));
        applicant.setReviewedAt(rs.getTimestamp("reviewed_at"));
        applicant.setCreatedAt(rs.getTimestamp("created_at"));
        applicant.setUpdatedAt(rs.getTimestamp("updated_at"));
        return applicant;
    }
}
