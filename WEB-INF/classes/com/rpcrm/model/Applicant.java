package com.rpcrm.model;

import java.sql.Date;
import java.sql.Timestamp;

/**
 * Applicant Model - JavaBean for applicant tracking
 */
public class Applicant {
    private int applicantId;
    private String name;
    private String email;
    private String phone;
    private String program;
    private String status;
    private Date applicationDate;
    private Integer reviewedBy;
    private Timestamp reviewedAt;
    private Timestamp createdAt;
    private Timestamp updatedAt;
    
    // Constructors
    public Applicant() {
    }
    
    public Applicant(String name, String email, String phone, String program, Date applicationDate) {
        this.name = name;
        this.email = email;
        this.phone = phone;
        this.program = program;
        this.applicationDate = applicationDate;
        this.status = "Pending";
    }
    
    // Getters and Setters
    public int getApplicantId() {
        return applicantId;
    }
    
    public void setApplicantId(int applicantId) {
        this.applicantId = applicantId;
    }
    
    public String getName() {
        return name;
    }
    
    public void setName(String name) {
        this.name = name;
    }
    
    public String getEmail() {
        return email;
    }
    
    public void setEmail(String email) {
        this.email = email;
    }
    
    public String getPhone() {
        return phone;
    }
    
    public void setPhone(String phone) {
        this.phone = phone;
    }
    
    public String getProgram() {
        return program;
    }
    
    public void setProgram(String program) {
        this.program = program;
    }
    
    public String getStatus() {
        return status;
    }
    
    public void setStatus(String status) {
        this.status = status;
    }
    
    public Date getApplicationDate() {
        return applicationDate;
    }
    
    public void setApplicationDate(Date applicationDate) {
        this.applicationDate = applicationDate;
    }
    
    public Integer getReviewedBy() {
        return reviewedBy;
    }
    
    public void setReviewedBy(Integer reviewedBy) {
        this.reviewedBy = reviewedBy;
    }
    
    public Timestamp getReviewedAt() {
        return reviewedAt;
    }
    
    public void setReviewedAt(Timestamp reviewedAt) {
        this.reviewedAt = reviewedAt;
    }
    
    public Timestamp getCreatedAt() {
        return createdAt;
    }
    
    public void setCreatedAt(Timestamp createdAt) {
        this.createdAt = createdAt;
    }
    
    public Timestamp getUpdatedAt() {
        return updatedAt;
    }
    
    public void setUpdatedAt(Timestamp updatedAt) {
        this.updatedAt = updatedAt;
    }
    
    // Status workflow methods
    public boolean isPending() {
        return "Pending".equals(this.status);
    }
    
    public boolean isApproved() {
        return "Approved".equals(this.status);
    }
    
    public boolean isRejected() {
        return "Rejected".equals(this.status);
    }
    
    public void approve() {
        this.status = "Approved";
    }
    
    public void reject() {
        this.status = "Rejected";
    }
    
    // Validation
    public boolean isValidEmail() {
        return email != null && email.matches("^[A-Za-z0-9+_.-]+@(.+)$");
    }
    
    @Override
    public String toString() {
        return "Applicant{" +
                "applicantId=" + applicantId +
                ", name='" + name + '\'' +
                ", email='" + email + '\'' +
                ", program='" + program + '\'' +
                ", status='" + status + '\'' +
                ", applicationDate=" + applicationDate +
                '}';
    }
}
