<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.*, com.rpcrm.model.Course, com.rpcrm.model.Student" %>
<%
    if (session == null || session.getAttribute("userId") == null) { response.sendRedirect("login.jsp"); return; }
    List<Course> courses = (List<Course>) request.getAttribute("courses");
    List<Student> students = (List<Student>) request.getAttribute("students");
    if (courses == null) courses = new ArrayList<>();
    if (students == null) students = new ArrayList<>();
    String errorMessage = (String) request.getAttribute("errorMessage");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8"><meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Record Attendance - RP Kigali CRM</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.0/font/bootstrap-icons.css">
    <link rel="stylesheet" href="css/styles.css">
</head>
<body>
    <nav class="navbar navbar-expand-lg navbar-dark bg-primary"><div class="container-fluid"><a class="navbar-brand" href="dashboard"><strong>RP Kigali CRM</strong></a></div></nav>
    <div class="container mt-4">
        <div class="row justify-content-center"><div class="col-md-8">
            <div class="card shadow">
                <div class="card-header bg-success text-white"><h4 class="mb-0"><i class="bi bi-calendar-check"></i> Record Attendance</h4></div>
                <div class="card-body">
                    <% if (errorMessage != null) { %><div class="alert alert-danger"><%= errorMessage %></div><% } %>
                    <form method="post" action="attendance">
                        <input type="hidden" name="action" value="add">
                        <div class="row mb-3">
                            <div class="col-md-6">
                                <label for="studentId" class="form-label">Student *</label>
                                <select class="form-select" id="studentId" name="studentId" required>
                                    <option value="">Select Student</option>
                                    <% 
                                        String selectedStudentId = request.getParameter("studentId");
                                        for (Student s : students) { if ("Active".equals(s.getStatus())) { 
                                            boolean isSelected = selectedStudentId != null && selectedStudentId.equals(String.valueOf(s.getStudentId()));
                                    %>
                                        <option value="<%= s.getStudentId() %>" <%= isSelected ? "selected" : "" %>><%= s.getName() %></option>
                                    <% }} %>
                                </select>
                            </div>
                            <div class="col-md-6">
                                <label for="courseId" class="form-label">Course *</label>
                                <select class="form-select" id="courseId" name="courseId" required>
                                    <option value="">Select Course</option>
                                    <% for (Course c : courses) { %>
                                        <option value="<%= c.getCourseId() %>"><%= c.getCourseCode() %> - <%= c.getCourseName() %></option>
                                    <% } %>
                                </select>
                            </div>
                        </div>
                        <div class="row mb-3">
                            <div class="col-md-6">
                                <label for="attendanceDate" class="form-label">Date *</label>
                                <input type="date" class="form-control" id="attendanceDate" name="attendanceDate" required>
                            </div>
                            <div class="col-md-6">
                                <label for="status" class="form-label">Status *</label>
                                <select class="form-select" id="status" name="status" required>
                                    <option value="Present">Present</option>
                                    <option value="Absent">Absent</option>
                                    <option value="Late">Late</option>
                                    <option value="Excused">Excused</option>
                                </select>
                            </div>
                        </div>
                        <div class="mb-3">
                            <label for="remarks" class="form-label">Remarks</label>
                            <input type="text" class="form-control" id="remarks" name="remarks">
                        </div>
                        <div class="d-flex justify-content-between">
                            <a href="attendance" class="btn btn-secondary"><i class="bi bi-arrow-left"></i> Back</a>
                            <button type="submit" class="btn btn-success"><i class="bi bi-check-circle"></i> Record Attendance</button>
                        </div>
                    </form>
                </div>
            </div>
        </div></div>
    </div>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
