package com.rpcrm.dao;

import com.rpcrm.config.DatabaseConfig;
import com.rpcrm.model.Fee;

import java.math.BigDecimal;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

/**
 * FeeDAO - Data Access Object for Fee Management operations
 */
public class FeeDAO {

    public boolean addFee(Fee fee) {
        String sql = "INSERT INTO fees (student_id, fee_type, amount, due_date, paid_amount, payment_date, " +
                "payment_status, academic_year, semester, remarks, created_by) " +
                "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";

        try (Connection conn = DatabaseConfig.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, fee.getStudentId());
            stmt.setString(2, fee.getFeeType());
            stmt.setBigDecimal(3, fee.getAmount());
            stmt.setDate(4, fee.getDueDate());
            stmt.setBigDecimal(5, fee.getPaidAmount() != null ? fee.getPaidAmount() : BigDecimal.ZERO);
            stmt.setDate(6, fee.getPaymentDate());
            stmt.setString(7, fee.getPaymentStatus() != null ? fee.getPaymentStatus() : "Pending");
            stmt.setString(8, fee.getAcademicYear());
            stmt.setString(9, fee.getSemester());
            stmt.setString(10, fee.getRemarks());
            stmt.setObject(11, fee.getCreatedBy());

            return stmt.executeUpdate() > 0;

        } catch (SQLException e) {
            System.err.println("Error adding fee: " + e.getMessage());
            e.printStackTrace();
            return false;
        }
    }

    public List<Fee> getAllFees() {
        List<Fee> list = new ArrayList<>();
        String sql = "SELECT f.*, s.name as student_name FROM fees f " +
                "JOIN students s ON f.student_id = s.student_id " +
                "ORDER BY f.due_date DESC";

        try (Connection conn = DatabaseConfig.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {

            while (rs.next()) {
                list.add(extractFromResultSet(rs));
            }

        } catch (SQLException e) {
            System.err.println("Error getting fees: " + e.getMessage());
            e.printStackTrace();
        }

        return list;
    }

    public List<Fee> getFeesByStudent(int studentId) {
        List<Fee> list = new ArrayList<>();
        String sql = "SELECT f.*, s.name as student_name FROM fees f " +
                "JOIN students s ON f.student_id = s.student_id " +
                "WHERE f.student_id = ? ORDER BY f.due_date DESC";

        try (Connection conn = DatabaseConfig.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, studentId);
            ResultSet rs = stmt.executeQuery();

            while (rs.next()) {
                list.add(extractFromResultSet(rs));
            }

        } catch (SQLException e) {
            System.err.println("Error getting fees by student: " + e.getMessage());
            e.printStackTrace();
        }

        return list;
    }

    public List<Fee> getFeesByStatus(String status) {
        List<Fee> list = new ArrayList<>();
        String sql = "SELECT f.*, s.name as student_name FROM fees f " +
                "JOIN students s ON f.student_id = s.student_id " +
                "WHERE f.payment_status = ? ORDER BY f.due_date DESC";

        try (Connection conn = DatabaseConfig.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setString(1, status);
            ResultSet rs = stmt.executeQuery();

            while (rs.next()) {
                list.add(extractFromResultSet(rs));
            }

        } catch (SQLException e) {
            System.err.println("Error getting fees by status: " + e.getMessage());
            e.printStackTrace();
        }

        return list;
    }

    public Fee getFeeById(int feeId) {
        String sql = "SELECT f.*, s.name as student_name FROM fees f " +
                "JOIN students s ON f.student_id = s.student_id " +
                "WHERE f.fee_id = ?";

        try (Connection conn = DatabaseConfig.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, feeId);
            ResultSet rs = stmt.executeQuery();

            if (rs.next()) {
                return extractFromResultSet(rs);
            }

        } catch (SQLException e) {
            System.err.println("Error getting fee: " + e.getMessage());
            e.printStackTrace();
        }

        return null;
    }

    public boolean updateFee(Fee fee) {
        String sql = "UPDATE fees SET fee_type = ?, amount = ?, due_date = ?, paid_amount = ?, " +
                "payment_date = ?, payment_status = ?, academic_year = ?, semester = ?, remarks = ? " +
                "WHERE fee_id = ?";

        try (Connection conn = DatabaseConfig.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setString(1, fee.getFeeType());
            stmt.setBigDecimal(2, fee.getAmount());
            stmt.setDate(3, fee.getDueDate());
            stmt.setBigDecimal(4, fee.getPaidAmount());
            stmt.setDate(5, fee.getPaymentDate());
            stmt.setString(6, fee.getPaymentStatus());
            stmt.setString(7, fee.getAcademicYear());
            stmt.setString(8, fee.getSemester());
            stmt.setString(9, fee.getRemarks());
            stmt.setInt(10, fee.getFeeId());

            return stmt.executeUpdate() > 0;

        } catch (SQLException e) {
            System.err.println("Error updating fee: " + e.getMessage());
            e.printStackTrace();
            return false;
        }
    }

    public boolean recordPayment(int feeId, BigDecimal paymentAmount) {
        String sql = "UPDATE fees SET paid_amount = paid_amount + ?, payment_date = CURDATE(), " +
                "payment_status = CASE " +
                "  WHEN paid_amount + ? >= amount THEN 'Paid' " +
                "  WHEN paid_amount + ? > 0 THEN 'Partial' " +
                "  ELSE payment_status END " +
                "WHERE fee_id = ?";

        try (Connection conn = DatabaseConfig.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setBigDecimal(1, paymentAmount);
            stmt.setBigDecimal(2, paymentAmount);
            stmt.setBigDecimal(3, paymentAmount);
            stmt.setInt(4, feeId);

            return stmt.executeUpdate() > 0;

        } catch (SQLException e) {
            System.err.println("Error recording payment: " + e.getMessage());
            e.printStackTrace();
            return false;
        }
    }

    public boolean deleteFee(int feeId) {
        String sql = "DELETE FROM fees WHERE fee_id = ?";

        try (Connection conn = DatabaseConfig.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, feeId);
            return stmt.executeUpdate() > 0;

        } catch (SQLException e) {
            System.err.println("Error deleting fee: " + e.getMessage());
            e.printStackTrace();
            return false;
        }
    }

    public int getUnpaidFeesCount() {
        String sql = "SELECT COUNT(*) as total FROM fees WHERE payment_status IN ('Pending', 'Partial', 'Overdue')";

        try (Connection conn = DatabaseConfig.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {

            if (rs.next()) {
                return rs.getInt("total");
            }

        } catch (SQLException e) {
            System.err.println("Error getting unpaid fees count: " + e.getMessage());
            e.printStackTrace();
        }

        return 0;
    }

    public BigDecimal getTotalOutstanding() {
        String sql = "SELECT SUM(amount - paid_amount) as total FROM fees WHERE payment_status IN ('Pending', 'Partial', 'Overdue')";

        try (Connection conn = DatabaseConfig.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {

            if (rs.next()) {
                BigDecimal total = rs.getBigDecimal("total");
                return total != null ? total : BigDecimal.ZERO;
            }

        } catch (SQLException e) {
            System.err.println("Error getting total outstanding: " + e.getMessage());
            e.printStackTrace();
        }

        return BigDecimal.ZERO;
    }

    private Fee extractFromResultSet(ResultSet rs) throws SQLException {
        Fee fee = new Fee();
        fee.setFeeId(rs.getInt("fee_id"));
        fee.setStudentId(rs.getInt("student_id"));
        fee.setStudentName(rs.getString("student_name"));
        fee.setFeeType(rs.getString("fee_type"));
        fee.setAmount(rs.getBigDecimal("amount"));
        fee.setDueDate(rs.getDate("due_date"));
        fee.setPaidAmount(rs.getBigDecimal("paid_amount"));
        fee.setPaymentDate(rs.getDate("payment_date"));
        fee.setPaymentStatus(rs.getString("payment_status"));
        fee.setAcademicYear(rs.getString("academic_year"));
        fee.setSemester(rs.getString("semester"));
        fee.setRemarks(rs.getString("remarks"));
        fee.setCreatedBy((Integer) rs.getObject("created_by"));
        fee.setCreatedAt(rs.getTimestamp("created_at"));
        fee.setUpdatedAt(rs.getTimestamp("updated_at"));
        return fee;
    }
}
