package com.rpcrm.model;

import java.sql.Timestamp;

/**
 * Communication Model - JavaBean for notifications/messages
 */
public class Communication {
    private int commId;
    private String subject;
    private String message;
    private String commType;
    private String targetAudience;
    private Integer targetId;
    private Integer sentBy;
    private Timestamp sentAt;
    private String status;

    public Communication() {}

    public Communication(String subject, String message, String commType, String targetAudience) {
        this.subject = subject;
        this.message = message;
        this.commType = commType;
        this.targetAudience = targetAudience;
        this.status = "Sent";
    }

    public int getCommId() { return commId; }
    public void setCommId(int commId) { this.commId = commId; }

    public String getSubject() { return subject; }
    public void setSubject(String subject) { this.subject = subject; }

    public String getMessage() { return message; }
    public void setMessage(String message) { this.message = message; }

    public String getCommType() { return commType; }
    public void setCommType(String commType) { this.commType = commType; }

    public String getTargetAudience() { return targetAudience; }
    public void setTargetAudience(String targetAudience) { this.targetAudience = targetAudience; }

    public Integer getTargetId() { return targetId; }
    public void setTargetId(Integer targetId) { this.targetId = targetId; }

    public Integer getSentBy() { return sentBy; }
    public void setSentBy(Integer sentBy) { this.sentBy = sentBy; }

    public Timestamp getSentAt() { return sentAt; }
    public void setSentAt(Timestamp sentAt) { this.sentAt = sentAt; }

    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }

    @Override
    public String toString() {
        return "Communication{commId=" + commId + ", subject='" + subject + "', commType='" + commType + "'}";
    }
}
