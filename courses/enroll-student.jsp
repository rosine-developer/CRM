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
    <title>Enroll Student - RP Kigali CRM</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.0/font/bootstrap-icons.css">
    <link rel="stylesheet" href="css/styles.css">
</head>
<body>
    <nav class="navbar navbar-expand-lg navbar-dark bg-primary"><div class="container-fluid"><a class="navbar-brand" href="dashboard"><strong>RP Kigali CRM</strong></a></div></nav>
    <div class="container mt-4">
        <div class="row justify-content-center"><div class="col-md-8">
            <div class="card shadow">
                <div class="card-header bg-success text-white"><h4 class="mb-0"><i class="bi bi-person-plus"></i> Enroll Student in Course</h4></div>
                <div class="card-body">
                    <% if (errorMessage != null) { %><div class="alert alert-danger"><%= errorMessage %></div><% } %>
                    <form method="post" action="courses">
                        <input type="hidden" name="action" value="enroll">
                        <div class="mb-3">
                            <label for="studentId" class="form-label">Student *</label>
                            <select class="form-select" id="studentId" name="studentId" required>
                                <option value="">Select Student</option>
                                <% for (Student s : students) { if ("Active".equals(s.getStatus())) { %>
                                    <option value="<%= s.getStudentId() %>"><%= s.getName() %> - <%= s.getProgram() %> (Year <%= s.getYear() %>)</option>
                                <% }} %>
                            </select>
                        </div>
                        <div class="mb-3">
                            <label for="courseId" class="form-label">Course *</label>
                            <select class="form-select" id="courseId" name="courseId" required>
                                <option value="">Select Course</option>
                                <% for (Course c : courses) { if ("Active".equals(c.getStatus())) { %>
                                    <option value="<%= c.getCourseId() %>"><%= c.getCourseCode() %> - <%= c.getCourseName() %> (<%= c.getEnrolledCount() %>/<%= c.getMaxStudents() %>)</option>
                                <% }} %>
                            </select>
                        </div>
                        <div class="d-flex justify-content-between">
                            <a href="courses" class="btn btn-secondary"><i class="bi bi-arrow-left"></i> Back</a>
                            <button type="submit" class="btn btn-success"><i class="bi bi-check-circle"></i> Enroll Student</button>
                        </div>
                    </form>
                </div>
            </div>
        </div></div>
    </div>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
