package com.rp.crm.model;

import java.sql.Timestamp;

/**
 * DepartmentUser model class representing department-specific users
 */
public class DepartmentUser {
    private int deptUserId;
    private int departmentId;
    private String username;
    private String password;
    private String email;
    private String fullName;
    private Timestamp createdAt;

    // Additional fields for joining with department
    private String departmentName;
    private String departmentCode;

    // Constructors
    public DepartmentUser() {
    }

    public DepartmentUser(int deptUserId, int departmentId, String username, String email, String fullName) {
        this.deptUserId = deptUserId;
        this.departmentId = departmentId;
        this.username = username;
        this.email = email;
        this.fullName = fullName;
    }

    // Getters and Setters
    public int getDeptUserId() {
        return deptUserId;
    }

    public void setDeptUserId(int deptUserId) {
        this.deptUserId = deptUserId;
    }

    public int getDepartmentId() {
        return departmentId;
    }

    public void setDepartmentId(int departmentId) {
        this.departmentId = departmentId;
    }

    public String getUsername() {
        return username;
    }

    public void setUsername(String username) {
        this.username = username;
    }

    public String getPassword() {
        return password;
    }

    public void setPassword(String password) {
        this.password = password;
    }

    public String getEmail() {
        return email;
    }

    public void setEmail(String email) {
        this.email = email;
    }

    public String getFullName() {
        return fullName;
    }

    public void setFullName(String fullName) {
        this.fullName = fullName;
    }

    public Timestamp getCreatedAt() {
        return createdAt;
    }

    public void setCreatedAt(Timestamp createdAt) {
        this.createdAt = createdAt;
    }

    public String getDepartmentName() {
        return departmentName;
    }

    public void setDepartmentName(String departmentName) {
        this.departmentName = departmentName;
    }

    public String getDepartmentCode() {
        return departmentCode;
    }

    public void setDepartmentCode(String departmentCode) {
        this.departmentCode = departmentCode;
    }

    @Override
    public String toString() {
        return "DepartmentUser{" +
                "deptUserId=" + deptUserId +
                ", departmentId=" + departmentId +
                ", username='" + username + '\'' +
                ", email='" + email + '\'' +
                ", fullName='" + fullName + '\'' +
                ", departmentName='" + departmentName + '\'' +
                '}';
    }
}
