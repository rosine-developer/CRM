package com.rpcrm.model;

import java.sql.Timestamp;

/**
 * Complaint Model - JavaBean for student support tickets
 */
public class Complaint {
    private int complaintId;
    private int studentId;
    private String studentName;
    private String category;
    private String subject;
    private String description;
    private String priority;
    private String status;
    private Integer assignedTo;
    private String assignedToName;
    private String resolution;
    private Timestamp createdAt;
    private Timestamp updatedAt;
    private Timestamp resolvedAt;

    public Complaint() {}

    public Complaint(int studentId, String category, String subject, String description) {
        this.studentId = studentId;
        this.category = category;
        this.subject = subject;
        this.description = description;
        this.priority = "Medium";
        this.status = "Open";
    }

    public int getComplaintId() { return complaintId; }
    public void setComplaintId(int complaintId) { this.complaintId = complaintId; }

    public int getStudentId() { return studentId; }
    public void setStudentId(int studentId) { this.studentId = studentId; }

    public String getStudentName() { return studentName; }
    public void setStudentName(String studentName) { this.studentName = studentName; }

    public String getCategory() { return category; }
    public void setCategory(String category) { this.category = category; }

    public String getSubject() { return subject; }
    public void setSubject(String subject) { this.subject = subject; }

    public String getDescription() { return description; }
    public void setDescription(String description) { this.description = description; }

    public String getPriority() { return priority; }
    public void setPriority(String priority) { this.priority = priority; }

    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }

    public Integer getAssignedTo() { return assignedTo; }
    public void setAssignedTo(Integer assignedTo) { this.assignedTo = assignedTo; }

    public String getAssignedToName() { return assignedToName; }
    public void setAssignedToName(String assignedToName) { this.assignedToName = assignedToName; }

    public String getResolution() { return resolution; }
    public void setResolution(String resolution) { this.resolution = resolution; }

    public Timestamp getCreatedAt() { return createdAt; }
    public void setCreatedAt(Timestamp createdAt) { this.createdAt = createdAt; }

    public Timestamp getUpdatedAt() { return updatedAt; }
    public void setUpdatedAt(Timestamp updatedAt) { this.updatedAt = updatedAt; }

    public Timestamp getResolvedAt() { return resolvedAt; }
    public void setResolvedAt(Timestamp resolvedAt) { this.resolvedAt = resolvedAt; }

    public boolean isOpen() { return "Open".equals(this.status); }
    public boolean isResolved() { return "Resolved".equals(this.status); }

    @Override
    public String toString() {
        return "Complaint{complaintId=" + complaintId + ", category='" + category + "', status='" + status + "'}";
    }
}
