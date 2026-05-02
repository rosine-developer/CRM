package com.rpcrm.dao;

import com.rpcrm.config.DatabaseConfig;
import com.rpcrm.model.Alumni;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

/**
 * AlumniDAO - Data Access Object for Alumni operations
 * Handles all database operations for alumni management
 */
public class AlumniDAO {

    /**
     * Add new alumni
     * 
     * @param alumni Alumni object
     * @return true if successful, false otherwise
     */
    public boolean addAlumni(Alumni alumni) {
        // Check for duplicate email
        if (isEmailExists(alumni.getEmail())) {
            System.err.println("Alumni with email " + alumni.getEmail() + " already exists");
            return false;
        }

        String sql = "INSERT INTO alumni (name, email, phone, program, graduation_year, job_status, current_employer) "
                +
                "VALUES (?, ?, ?, ?, ?, ?, ?)";

        try (Connection conn = DatabaseConfig.getConnection();
                PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setString(1, alumni.getName().trim());
            stmt.setString(2, alumni.getEmail().trim());
            stmt.setString(3, alumni.getPhone() != null ? alumni.getPhone().trim() : null);
            stmt.setString(4, alumni.getProgram().trim());
            stmt.setInt(5, alumni.getGraduationYear());
            stmt.setString(6, alumni.getJobStatus() != null ? alumni.getJobStatus() : "Unemployed");
            stmt.setString(7, alumni.getCurrentEmployer());

            int rowsAffected = stmt.executeUpdate();
            return rowsAffected > 0;

        } catch (SQLException e) {
            System.err.println("Error adding alumni: " + e.getMessage());
            e.printStackTrace();
            return false;
        }
    }

    /**
     * Get alumni by ID
     * 
     * @param alumniId Alumni ID
     * @return Alumni object or null
     */
    public Alumni getAlumniById(int alumniId) {
        String sql = "SELECT * FROM alumni WHERE alumni_id = ?";

        try (Connection conn = DatabaseConfig.getConnection();
                PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, alumniId);
            ResultSet rs = stmt.executeQuery();

            if (rs.next()) {
                return extractAlumniFromResultSet(rs);
            }

        } catch (SQLException e) {
            System.err.println("Error getting alumni: " + e.getMessage());
            e.printStackTrace();
        }

        return null;
    }

    /**
     * Get all alumni
     * 
     * @return List of all alumni
     */
    public List<Alumni> getAllAlumni() {
        List<Alumni> alumniList = new ArrayList<>();
        String sql = "SELECT * FROM alumni ORDER BY graduation_year DESC, name ASC";

        try (Connection conn = DatabaseConfig.getConnection();
                Statement stmt = conn.createStatement();
                ResultSet rs = stmt.executeQuery(sql)) {

            while (rs.next()) {
                alumniList.add(extractAlumniFromResultSet(rs));
            }

        } catch (SQLException e) {
            System.err.println("Error getting all alumni: " + e.getMessage());
            e.printStackTrace();
        }

        return alumniList;
    }

    /**
     * Update alumni information
     * 
     * @param alumni Alumni object with updated data
     * @return true if successful, false otherwise
     */
    public boolean updateAlumni(Alumni alumni) {
        String sql = "UPDATE alumni SET name = ?, email = ?, phone = ?, program = ?, " +
                "graduation_year = ?, job_status = ?, current_employer = ? WHERE alumni_id = ?";

        try (Connection conn = DatabaseConfig.getConnection();
                PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setString(1, alumni.getName().trim());
            stmt.setString(2, alumni.getEmail().trim());
            stmt.setString(3, alumni.getPhone() != null ? alumni.getPhone().trim() : null);
            stmt.setString(4, alumni.getProgram().trim());
            stmt.setInt(5, alumni.getGraduationYear());
            stmt.setString(6, alumni.getJobStatus());
            stmt.setString(7, alumni.getCurrentEmployer());
            stmt.setInt(8, alumni.getAlumniId());

            int rowsAffected = stmt.executeUpdate();
            return rowsAffected > 0;

        } catch (SQLException e) {
            System.err.println("Error updating alumni: " + e.getMessage());
            e.printStackTrace();
            return false;
        }
    }

    /**
     * Delete alumni
     * 
     * @param alumniId Alumni ID
     * @return true if successful, false otherwise
     */
    public boolean deleteAlumni(int alumniId) {
        String sql = "DELETE FROM alumni WHERE alumni_id = ?";

        try (Connection conn = DatabaseConfig.getConnection();
                PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, alumniId);
            int rowsAffected = stmt.executeUpdate();
            return rowsAffected > 0;

        } catch (SQLException e) {
            System.err.println("Error deleting alumni: " + e.getMessage());
            e.printStackTrace();
            return false;
        }
    }

    /**
     * Get alumni by graduation year
     * 
     * @param year Graduation year
     * @return List of alumni who graduated in the specified year
     */
    public List<Alumni> getAlumniByYear(int year) {
        List<Alumni> alumniList = new ArrayList<>();
        String sql = "SELECT * FROM alumni WHERE graduation_year = ? ORDER BY name ASC";

        try (Connection conn = DatabaseConfig.getConnection();
                PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, year);
            ResultSet rs = stmt.executeQuery();

            while (rs.next()) {
                alumniList.add(extractAlumniFromResultSet(rs));
            }

        } catch (SQLException e) {
            System.err.println("Error getting alumni by year: " + e.getMessage());
            e.printStackTrace();
        }

        return alumniList;
    }

    /**
     * Get alumni by job status
     * 
     * @param jobStatus Job status
     * @return List of alumni with the specified job status
     */
    public List<Alumni> getAlumniByJobStatus(String jobStatus) {
        List<Alumni> alumniList = new ArrayList<>();
        String sql = "SELECT * FROM alumni WHERE job_status = ? ORDER BY graduation_year DESC";

        try (Connection conn = DatabaseConfig.getConnection();
                PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setString(1, jobStatus);
            ResultSet rs = stmt.executeQuery();

            while (rs.next()) {
                alumniList.add(extractAlumniFromResultSet(rs));
            }

        } catch (SQLException e) {
            System.err.println("Error getting alumni by job status: " + e.getMessage());
            e.printStackTrace();
        }

        return alumniList;
    }

    /**
     * Get total alumni count
     * 
     * @return Total number of alumni
     */
    public int getTotalAlumniCount() {
        String sql = "SELECT COUNT(*) as total FROM alumni";

        try (Connection conn = DatabaseConfig.getConnection();
                Statement stmt = conn.createStatement();
                ResultSet rs = stmt.executeQuery(sql)) {

            if (rs.next()) {
                return rs.getInt("total");
            }

        } catch (SQLException e) {
            System.err.println("Error getting alumni count: " + e.getMessage());
            e.printStackTrace();
        }

        return 0;
    }

    /**
     * Get employment statistics
     * 
     * @return Array with [employed, unemployed] counts
     */
    public int[] getEmploymentStats() {
        int[] stats = new int[2]; // [employed, unemployed]
        String sql = "SELECT " +
                "SUM(CASE WHEN job_status IN ('Employed', 'Self-Employed') THEN 1 ELSE 0 END) as employed, " +
                "SUM(CASE WHEN job_status = 'Unemployed' THEN 1 ELSE 0 END) as unemployed " +
                "FROM alumni";

        try (Connection conn = DatabaseConfig.getConnection();
                Statement stmt = conn.createStatement();
                ResultSet rs = stmt.executeQuery(sql)) {

            if (rs.next()) {
                stats[0] = rs.getInt("employed");
                stats[1] = rs.getInt("unemployed");
            }

        } catch (SQLException e) {
            System.err.println("Error getting employment stats: " + e.getMessage());
            e.printStackTrace();
        }

        return stats;
    }

    /**
     * Check if email already exists
     * 
     * @param email Email to check
     * @return true if exists, false otherwise
     */
    private boolean isEmailExists(String email) {
        String sql = "SELECT COUNT(*) as count FROM alumni WHERE email = ?";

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
     * Extract Alumni object from ResultSet
     * 
     * @param rs ResultSet
     * @return Alumni object
     * @throws SQLException if error occurs
     */
    private Alumni extractAlumniFromResultSet(ResultSet rs) throws SQLException {
        Alumni alumni = new Alumni();
        alumni.setAlumniId(rs.getInt("alumni_id"));
        alumni.setName(rs.getString("name"));
        alumni.setEmail(rs.getString("email"));
        alumni.setPhone(rs.getString("phone"));
        alumni.setProgram(rs.getString("program"));
        alumni.setGraduationYear(rs.getInt("graduation_year"));
        alumni.setJobStatus(rs.getString("job_status"));
        alumni.setCurrentEmployer(rs.getString("current_employer"));
        alumni.setCreatedAt(rs.getTimestamp("created_at"));
        alumni.setUpdatedAt(rs.getTimestamp("updated_at"));
        return alumni;
    }
}
