<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.*, com.rpcrm.model.Course" %>
<%
    if (session == null || session.getAttribute("userId") == null) { response.sendRedirect("login.jsp"); return; }
    String username = (String) session.getAttribute("username");
    String userRole = (String) session.getAttribute("userRole");
    List<Course> courses = (List<Course>) request.getAttribute("courses");
    if (courses == null) courses = new ArrayList<>();
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Courses - RP Kigali CRM</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.0/font/bootstrap-icons.css">
    <link rel="stylesheet" href="css/styles.css">
</head>
<body>
    <nav class="navbar navbar-expand-lg navbar-dark bg-primary">
        <div class="container-fluid">
            <a class="navbar-brand" href="dashboard"><strong>RP Kigali CRM</strong></a>
            <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
                <span class="navbar-toggler-icon"></span>
            </button>
            <div class="collapse navbar-collapse" id="navbarNav">
                <ul class="navbar-nav me-auto">
                    <li class="nav-item"><a class="nav-link" href="dashboard"><i class="bi bi-speedometer2"></i> Dashboard</a></li>
                    <li class="nav-item"><a class="nav-link active" href="courses"><i class="bi bi-book"></i> Courses</a></li>
                    <li class="nav-item"><a class="nav-link" href="attendance"><i class="bi bi-calendar-check"></i> Attendance</a></li>
                </ul>
                <ul class="navbar-nav">
                    <li class="nav-item dropdown">
                        <a class="nav-link dropdown-toggle" href="#" data-bs-toggle="dropdown">
                            <i class="bi bi-person-circle"></i> <%= username %>
                        </a>
                        <ul class="dropdown-menu dropdown-menu-end">
                            <li><a class="dropdown-item" href="logout"><i class="bi bi-box-arrow-right"></i> Logout</a></li>
                        </ul>
                    </li>
                </ul>
            </div>
        </div>
    </nav>

    <div class="container mt-4">
        <div class="d-flex justify-content-between align-items-center mb-4">
            <h2><i class="bi bi-book text-info"></i> Course Management</h2>
            <div>
                <a href="courses?action=enroll" class="btn btn-success me-2"><i class="bi bi-person-plus"></i> Enroll Student</a>
                <a href="courses?action=add" class="btn btn-primary"><i class="bi bi-plus-circle"></i> Add Course</a>
            </div>
        </div>

        <div class="card">
            <div class="card-body">
                <div class="table-responsive">
                    <table class="table table-hover">
                        <thead class="table-dark">
                            <tr>
                                <th>Code</th>
                                <th>Course Name</th>
                                <th>Department</th>
                                <th>Credits</th>
                                <th>Semester</th>
                                <th>Instructor</th>
                                <th>Enrolled</th>
                                <th>Status</th>
                                <th>Actions</th>
                            </tr>
                        </thead>
                        <tbody>
                            <% if (courses.isEmpty()) { %>
                                <tr><td colspan="9" class="text-center text-muted">No courses found</td></tr>
                            <% } else { for (Course c : courses) { %>
                                <tr>
                                    <td><strong><%= c.getCourseCode() %></strong></td>
                                    <td><%= c.getCourseName() %></td>
                                    <td><%= c.getDepartmentName() != null ? c.getDepartmentName() : "N/A" %></td>
                                    <td><%= c.getCredits() %></td>
                                    <td><%= c.getSemester() %></td>
                                    <td><%= c.getInstructor() != null ? c.getInstructor() : "TBA" %></td>
                                    <td><span class="badge bg-info"><%= c.getEnrolledCount() %>/<%= c.getMaxStudents() %></span></td>
                                    <td><span class="badge bg-<%= "Active".equals(c.getStatus()) ? "success" : "secondary" %>"><%= c.getStatus() %></span></td>
                                    <td>
                                        <a href="courses?action=edit&id=<%= c.getCourseId() %>" class="btn btn-sm btn-outline-warning"><i class="bi bi-pencil"></i></a>
                                        <form method="post" action="courses" style="display:inline" onsubmit="return confirm('Delete this course?')">
                                            <input type="hidden" name="action" value="delete">
                                            <input type="hidden" name="id" value="<%= c.getCourseId() %>">
                                            <button type="submit" class="btn btn-sm btn-outline-danger"><i class="bi bi-trash"></i></button>
                                        </form>
                                    </td>
                                </tr>
                            <% }} %>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
