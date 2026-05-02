<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.*, com.rpcrm.model.Attendance, com.rpcrm.model.Course" %>
<%
    if (session == null || session.getAttribute("userId") == null) { response.sendRedirect("login.jsp"); return; }
    String username = (String) session.getAttribute("username");
    List<Attendance> attendanceList = (List<Attendance>) request.getAttribute("attendanceList");
    List<Course> courses = (List<Course>) request.getAttribute("courses");
    String courseIdFilter = (String) request.getAttribute("courseIdFilter");
    if (attendanceList == null) attendanceList = new ArrayList<>();
    if (courses == null) courses = new ArrayList<>();
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8"><meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Attendance - RP Kigali CRM</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.0/font/bootstrap-icons.css">
    <link rel="stylesheet" href="css/styles.css">
</head>
<body>
    <nav class="navbar navbar-expand-lg navbar-dark bg-primary">
        <div class="container-fluid">
            <a class="navbar-brand" href="dashboard"><strong>RP Kigali CRM</strong></a>
            <div class="collapse navbar-collapse">
                <ul class="navbar-nav me-auto">
                    <li class="nav-item"><a class="nav-link" href="dashboard"><i class="bi bi-speedometer2"></i> Dashboard</a></li>
                    <li class="nav-item"><a class="nav-link" href="courses"><i class="bi bi-book"></i> Courses</a></li>
                    <li class="nav-item"><a class="nav-link active" href="attendance"><i class="bi bi-calendar-check"></i> Attendance</a></li>
                </ul>
                <ul class="navbar-nav"><li class="nav-item"><a class="nav-link" href="logout"><i class="bi bi-box-arrow-right"></i> Logout</a></li></ul>
            </div>
        </div>
    </nav>

    <div class="container mt-4">
        <div class="d-flex justify-content-between align-items-center mb-4">
            <h2><i class="bi bi-calendar-check text-success"></i> Attendance Tracking</h2>
            <a href="attendance?action=add" class="btn btn-primary"><i class="bi bi-plus-circle"></i> Record Attendance</a>
        </div>

        <!-- Filter -->
        <div class="card mb-4">
            <div class="card-body">
                <form method="get" action="attendance" class="row g-3 align-items-end">
                    <div class="col-md-4">
                        <label class="form-label">Filter by Course</label>
                        <select name="courseId" class="form-select">
                            <option value="">All Courses</option>
                            <% for (Course c : courses) { %>
                                <option value="<%= c.getCourseId() %>" <%= String.valueOf(c.getCourseId()).equals(courseIdFilter) ? "selected" : "" %>><%= c.getCourseCode() %> - <%= c.getCourseName() %></option>
                            <% } %>
                        </select>
                    </div>
                    <div class="col-md-2">
                        <button type="submit" class="btn btn-outline-primary w-100">Filter</button>
                    </div>
                </form>
            </div>
        </div>

        <div class="card">
            <div class="card-body">
                <div class="table-responsive">
                    <table class="table table-hover">
                        <thead class="table-dark">
                            <tr>
                                <th>Date</th>
                                <th>Student</th>
                                <th>Course</th>
                                <th>Status</th>
                                <th>Remarks</th>
                                <th>Actions</th>
                            </tr>
                        </thead>
                        <tbody>
                            <% if (attendanceList.isEmpty()) { %>
                                <tr><td colspan="6" class="text-center text-muted">No attendance records found</td></tr>
                            <% } else { for (Attendance a : attendanceList) { %>
                                <tr>
                                    <td><%= a.getAttendanceDate() %></td>
                                    <td><%= a.getStudentName() %></td>
                                    <td><strong><%= a.getCourseCode() %></strong> - <%= a.getCourseName() %></td>
                                    <td>
                                        <span class="badge bg-<%= "Present".equals(a.getStatus()) ? "success" : "Absent".equals(a.getStatus()) ? "danger" : "Late".equals(a.getStatus()) ? "warning" : "info" %>">
                                            <%= a.getStatus() %>
                                        </span>
                                    </td>
                                    <td><%= a.getRemarks() != null ? a.getRemarks() : "" %></td>
                                    <td>
                                        <form method="post" action="attendance" style="display:inline" onsubmit="return confirm('Delete?')">
                                            <input type="hidden" name="action" value="delete">
                                            <input type="hidden" name="id" value="<%= a.getAttendanceId() %>">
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
