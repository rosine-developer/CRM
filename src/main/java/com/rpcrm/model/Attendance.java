package com.rpcrm.model;

import java.sql.Date;
import java.sql.Timestamp;

/**
 * Attendance Model - JavaBean for attendance tracking
 */
public class Attendance {
    private int attendanceId;
    private int studentId;
    private String studentName;
    private int courseId;
    private String courseCode;
    private String courseName;
    private Date attendanceDate;
    private String status;
    private String remarks;
    private Integer recordedBy;
    private Timestamp recordedAt;

    public Attendance() {}

    public Attendance(int studentId, int courseId, Date attendanceDate, String status) {
        this.studentId = studentId;
        this.courseId = courseId;
        this.attendanceDate = attendanceDate;
        this.status = status;
    }

    public int getAttendanceId() { return attendanceId; }
    public void setAttendanceId(int attendanceId) { this.attendanceId = attendanceId; }

    public int getStudentId() { return studentId; }
    public void setStudentId(int studentId) { this.studentId = studentId; }

    public String getStudentName() { return studentName; }
    public void setStudentName(String studentName) { this.studentName = studentName; }

    public int getCourseId() { return courseId; }
    public void setCourseId(int courseId) { this.courseId = courseId; }

    public String getCourseCode() { return courseCode; }
    public void setCourseCode(String courseCode) { this.courseCode = courseCode; }

    public String getCourseName() { return courseName; }
    public void setCourseName(String courseName) { this.courseName = courseName; }

    public Date getAttendanceDate() { return attendanceDate; }
    public void setAttendanceDate(Date attendanceDate) { this.attendanceDate = attendanceDate; }

    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }

    public String getRemarks() { return remarks; }
    public void setRemarks(String remarks) { this.remarks = remarks; }

    public Integer getRecordedBy() { return recordedBy; }
    public void setRecordedBy(Integer recordedBy) { this.recordedBy = recordedBy; }

    public Timestamp getRecordedAt() { return recordedAt; }
    public void setRecordedAt(Timestamp recordedAt) { this.recordedAt = recordedAt; }

    @Override
    public String toString() {
        return "Attendance{attendanceId=" + attendanceId + ", studentId=" + studentId + ", courseId=" + courseId + ", status='" + status + "'}";
    }
}
