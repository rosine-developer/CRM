<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="com.rpcrm.model.Course" %>
<%
    if (session == null || session.getAttribute("userId") == null) { response.sendRedirect("login.jsp"); return; }
    Course course = (Course) request.getAttribute("course");
    if (course == null) { response.sendRedirect("courses"); return; }
    String errorMessage = (String) request.getAttribute("errorMessage");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8"><meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Edit Course - RP Kigali CRM</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.0/font/bootstrap-icons.css">
    <link rel="stylesheet" href="css/styles.css">
</head>
<body>
    <nav class="navbar navbar-expand-lg navbar-dark bg-primary"><div class="container-fluid"><a class="navbar-brand" href="dashboard"><strong>RP Kigali CRM</strong></a></div></nav>
    <div class="container mt-4">
        <div class="row justify-content-center"><div class="col-md-8">
            <div class="card shadow">
                <div class="card-header bg-info text-white"><h4 class="mb-0"><i class="bi bi-pencil"></i> Edit Course: <%= course.getCourseCode() %></h4></div>
                <div class="card-body">
                    <% if (errorMessage != null) { %><div class="alert alert-danger"><%= errorMessage %></div><% } %>
                    <form method="post" action="courses">
                        <input type="hidden" name="action" value="update">
                        <input type="hidden" name="courseId" value="<%= course.getCourseId() %>">
                        <div class="row mb-3">
                            <div class="col-md-4">
                                <label class="form-label">Course Code *</label>
                                <input type="text" class="form-control" name="courseCode" value="<%= course.getCourseCode() %>" required>
                            </div>
                            <div class="col-md-8">
                                <label class="form-label">Course Name *</label>
                                <input type="text" class="form-control" name="courseName" value="<%= course.getCourseName() %>" required>
                            </div>
                        </div>
                        <div class="row mb-3">
                            <div class="col-md-3">
                                <label class="form-label">Credits *</label>
                                <input type="number" class="form-control" name="credits" value="<%= course.getCredits() %>" min="1" max="6" required>
                            </div>
                            <div class="col-md-3">
                                <label class="form-label">Semester *</label>
                                <select class="form-select" name="semester" required>
                                    <option value="Semester 1" <%= "Semester 1".equals(course.getSemester()) ? "selected" : "" %>>Semester 1</option>
                                    <option value="Semester 2" <%= "Semester 2".equals(course.getSemester()) ? "selected" : "" %>>Semester 2</option>
                                    <option value="Summer" <%= "Summer".equals(course.getSemester()) ? "selected" : "" %>>Summer</option>
                                </select>
                            </div>
                            <div class="col-md-3">
                                <label class="form-label">Academic Year *</label>
                                <input type="text" class="form-control" name="academicYear" value="<%= course.getAcademicYear() %>" required>
                            </div>
                            <div class="col-md-3">
                                <label class="form-label">Status *</label>
                                <select class="form-select" name="status" required>
                                    <option value="Active" <%= "Active".equals(course.getStatus()) ? "selected" : "" %>>Active</option>
                                    <option value="Inactive" <%= "Inactive".equals(course.getStatus()) ? "selected" : "" %>>Inactive</option>
                                </select>
                            </div>
                        </div>
                        <div class="row mb-3">
                            <div class="col-md-6">
                                <label class="form-label">Instructor</label>
                                <input type="text" class="form-control" name="instructor" value="<%= course.getInstructor() != null ? course.getInstructor() : "" %>">
                            </div>
                            <div class="col-md-3">
                                <label class="form-label">Department ID</label>
                                <input type="number" class="form-control" name="departmentId" value="<%= course.getDepartmentId() != null ? course.getDepartmentId() : "" %>">
                            </div>
                            <div class="col-md-3">
                                <label class="form-label">Max Students</label>
                                <input type="number" class="form-control" name="maxStudents" value="<%= course.getMaxStudents() %>">
                            </div>
                        </div>
                        <div class="d-flex justify-content-between">
                            <a href="courses" class="btn btn-secondary"><i class="bi bi-arrow-left"></i> Back</a>
                            <button type="submit" class="btn btn-info text-white"><i class="bi bi-check-circle"></i> Update Course</button>
                        </div>
                    </form>
                </div>
            </div>
        </div></div>
    </div>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
