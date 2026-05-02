package com.rpcrm.model;

import java.sql.Timestamp;

/**
 * Alumni Model - JavaBean for alumni management
 */
public class Alumni {
    private int alumniId;
    private String name;
    private String email;
    private String phone;
    private String program;
    private int graduationYear;
    private String jobStatus;
    private String currentEmployer;
    private Timestamp createdAt;
    private Timestamp updatedAt;
    
    // Constructors
    public Alumni() {
    }
    
    public Alumni(String name, String email, String phone, String program, int graduationYear) {
        this.name = name;
        this.email = email;
        this.phone = phone;
        this.program = program;
        this.graduationYear = graduationYear;
        this.jobStatus = "Unemployed";
    }
    
    // Getters and Setters
    public int getAlumniId() {
        return alumniId;
    }
    
    public void setAlumniId(int alumniId) {
        this.alumniId = alumniId;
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
    
    public int getGraduationYear() {
        return graduationYear;
    }
    
    public void setGraduationYear(int graduationYear) {
        this.graduationYear = graduationYear;
    }
    
    public String getJobStatus() {
        return jobStatus;
    }
    
    public void setJobStatus(String jobStatus) {
        this.jobStatus = jobStatus;
    }
    
    public String getCurrentEmployer() {
        return currentEmployer;
    }
    
    public void setCurrentEmployer(String currentEmployer) {
        this.currentEmployer = currentEmployer;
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
    
    // Utility methods
    public boolean isEmployed() {
        return "Employed".equals(this.jobStatus) || "Self-Employed".equals(this.jobStatus);
    }
    
    public boolean isValidEmail() {
        return email != null && email.matches("^[A-Za-z0-9+_.-]+@(.+)$");
    }
    
    @Override
    public String toString() {
        return "Alumni{" +
                "alumniId=" + alumniId +
                ", name='" + name + '\'' +
                ", email='" + email + '\'' +
                ", program='" + program + '\'' +
                ", graduationYear=" + graduationYear +
                ", jobStatus='" + jobStatus + '\'' +
                ", currentEmployer='" + currentEmployer + '\'' +
                '}';
    }
}
