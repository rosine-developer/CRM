package com.rpcrm.dao;

import com.rpcrm.config.DatabaseConfig;
import com.rpcrm.model.Activity;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class ActivityDAO {

    public boolean addActivity(Activity activity) {
        String sql = "INSERT INTO activity_logs (user_id, username, action, details) VALUES (?, ?, ?, ?)";
        try (Connection conn = DatabaseConfig.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, activity.getUserId());
            pstmt.setString(2, activity.getUsername());
            pstmt.setString(3, activity.getAction());
            pstmt.setString(4, activity.getDetails());
            
            int rowsAffected = pstmt.executeUpdate();
            return rowsAffected > 0;
            
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public List<Activity> getDailyActivities(Date date) {
        List<Activity> activities = new ArrayList<>();
        String sql = "SELECT * FROM activity_logs WHERE DATE(created_at) = ? ORDER BY created_at DESC";
        
        try (Connection conn = DatabaseConfig.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setDate(1, date);
            ResultSet rs = pstmt.executeQuery();
            
            while (rs.next()) {
                Activity activity = new Activity();
                activity.setLogId(rs.getInt("log_id"));
                activity.setUserId(rs.getInt("user_id"));
                activity.setUsername(rs.getString("username"));
                activity.setAction(rs.getString("action"));
                activity.setDetails(rs.getString("details"));
                activity.setCreatedAt(rs.getTimestamp("created_at"));
                activities.add(activity);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return activities;
    }
}
