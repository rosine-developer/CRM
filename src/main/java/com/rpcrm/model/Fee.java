package com.rpcrm.model;

import java.math.BigDecimal;
import java.sql.Date;
import java.sql.Timestamp;

/**
 * Fee Model - JavaBean for fee management
 */
public class Fee {
    private int feeId;
    private int studentId;
    private String studentName;
    private String feeType;
    private BigDecimal amount;
    private Date dueDate;
    private BigDecimal paidAmount;
    private Date paymentDate;
    private String paymentStatus;
    private String academicYear;
    private String semester;
    private String remarks;
    private Integer createdBy;
    private Timestamp createdAt;
    private Timestamp updatedAt;

    public Fee() {}

    public Fee(int studentId, String feeType, BigDecimal amount, Date dueDate, String academicYear, String semester) {
        this.studentId = studentId;
        this.feeType = feeType;
        this.amount = amount;
        this.dueDate = dueDate;
        this.academicYear = academicYear;
        this.semester = semester;
        this.paidAmount = BigDecimal.ZERO;
        this.paymentStatus = "Pending";
    }

    public int getFeeId() { return feeId; }
    public void setFeeId(int feeId) { this.feeId = feeId; }

    public int getStudentId() { return studentId; }
    public void setStudentId(int studentId) { this.studentId = studentId; }

    public String getStudentName() { return studentName; }
    public void setStudentName(String studentName) { this.studentName = studentName; }

    public String getFeeType() { return feeType; }
    public void setFeeType(String feeType) { this.feeType = feeType; }

    public BigDecimal getAmount() { return amount; }
    public void setAmount(BigDecimal amount) { this.amount = amount; }

    public Date getDueDate() { return dueDate; }
    public void setDueDate(Date dueDate) { this.dueDate = dueDate; }

    public BigDecimal getPaidAmount() { return paidAmount; }
    public void setPaidAmount(BigDecimal paidAmount) { this.paidAmount = paidAmount; }

    public Date getPaymentDate() { return paymentDate; }
    public void setPaymentDate(Date paymentDate) { this.paymentDate = paymentDate; }

    public String getPaymentStatus() { return paymentStatus; }
    public void setPaymentStatus(String paymentStatus) { this.paymentStatus = paymentStatus; }

    public String getAcademicYear() { return academicYear; }
    public void setAcademicYear(String academicYear) { this.academicYear = academicYear; }

    public String getSemester() { return semester; }
    public void setSemester(String semester) { this.semester = semester; }

    public String getRemarks() { return remarks; }
    public void setRemarks(String remarks) { this.remarks = remarks; }

    public Integer getCreatedBy() { return createdBy; }
    public void setCreatedBy(Integer createdBy) { this.createdBy = createdBy; }

    public Timestamp getCreatedAt() { return createdAt; }
    public void setCreatedAt(Timestamp createdAt) { this.createdAt = createdAt; }

    public Timestamp getUpdatedAt() { return updatedAt; }
    public void setUpdatedAt(Timestamp updatedAt) { this.updatedAt = updatedAt; }

    public BigDecimal getBalance() {
        return amount.subtract(paidAmount != null ? paidAmount : BigDecimal.ZERO);
    }

    public boolean isOverdue() {
        return "Overdue".equals(this.paymentStatus) || "Pending".equals(this.paymentStatus);
    }

    @Override
    public String toString() {
        return "Fee{feeId=" + feeId + ", feeType='" + feeType + "', amount=" + amount + ", paymentStatus='" + paymentStatus + "'}";
    }
}
