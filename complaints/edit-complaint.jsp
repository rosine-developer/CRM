<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="com.rpcrm.model.Complaint" %>
<%
    if (session == null || session.getAttribute("userId") == null) { response.sendRedirect("login.jsp"); return; }
    Complaint complaint = (Complaint) request.getAttribute("complaint");
    if (complaint == null) { response.sendRedirect("complaints"); return; }
    String errorMessage = (String) request.getAttribute("errorMessage");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Edit Complaint - RP Kigali CRM</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.0/font/bootstrap-icons.css">
    <link rel="stylesheet" href="css/styles.css">
</head>
<body>
    <nav class="navbar navbar-expand-lg navbar-dark bg-primary">
        <div class="container-fluid">
            <a class="navbar-brand" href="dashboard"><strong>RP Kigali CRM</strong></a>
        </div>
    </nav>

    <div class="container mt-4">
        <div class="row justify-content-center">
            <div class="col-md-8">
                <div class="card shadow">
                    <div class="card-header bg-warning text-dark">
                        <h4 class="mb-0"><i class="bi bi-pencil"></i> Edit Complaint #<%= complaint.getComplaintId() %></h4>
                    </div>
                    <div class="card-body">
                        <% if (errorMessage != null) { %>
                            <div class="alert alert-danger"><%= errorMessage %></div>
                        <% } %>

                        <div class="alert alert-info">
                            <strong>Student:</strong> <%= complaint.getStudentName() != null ? complaint.getStudentName() : "N/A" %>
                        </div>

                        <form method="post" action="complaints">
                            <input type="hidden" name="action" value="update">
                            <input type="hidden" name="complaintId" value="<%= complaint.getComplaintId() %>">

                            <div class="row mb-3">
                                <div class="col-md-4">
                                    <label for="category" class="form-label">Category *</label>
                                    <select class="form-select" id="category" name="category" required>
                                        <option value="IT" <%= "IT".equals(complaint.getCategory()) ? "selected" : "" %>>IT</option>
                                        <option value="Hostel" <%= "Hostel".equals(complaint.getCategory()) ? "selected" : "" %>>Hostel</option>
                                        <option value="Academic" <%= "Academic".equals(complaint.getCategory()) ? "selected" : "" %>>Academic</option>
                                        <option value="Financial" <%= "Financial".equals(complaint.getCategory()) ? "selected" : "" %>>Financial</option>
                                        <option value="Library" <%= "Library".equals(complaint.getCategory()) ? "selected" : "" %>>Library</option>
                                        <option value="Other" <%= "Other".equals(complaint.getCategory()) ? "selected" : "" %>>Other</option>
                                    </select>
                                </div>
                                <div class="col-md-4">
                                    <label for="priority" class="form-label">Priority *</label>
                                    <select class="form-select" id="priority" name="priority" required>
                                        <option value="Low" <%= "Low".equals(complaint.getPriority()) ? "selected" : "" %>>Low</option>
                                        <option value="Medium" <%= "Medium".equals(complaint.getPriority()) ? "selected" : "" %>>Medium</option>
                                        <option value="High" <%= "High".equals(complaint.getPriority()) ? "selected" : "" %>>High</option>
                                        <option value="Critical" <%= "Critical".equals(complaint.getPriority()) ? "selected" : "" %>>Critical</option>
                                    </select>
                                </div>
                                <div class="col-md-4">
                                    <label for="status" class="form-label">Status *</label>
                                    <select class="form-select" id="status" name="status" required>
                                        <option value="Open" <%= "Open".equals(complaint.getStatus()) ? "selected" : "" %>>Open</option>
                                        <option value="In Progress" <%= "In Progress".equals(complaint.getStatus()) ? "selected" : "" %>>In Progress</option>
                                        <option value="Resolved" <%= "Resolved".equals(complaint.getStatus()) ? "selected" : "" %>>Resolved</option>
                                        <option value="Closed" <%= "Closed".equals(complaint.getStatus()) ? "selected" : "" %>>Closed</option>
                                    </select>
                                </div>
                            </div>

                            <div class="mb-3">
                                <label for="subject" class="form-label">Subject *</label>
                                <input type="text" class="form-control" id="subject" name="subject" value="<%= complaint.getSubject() %>" required>
                            </div>

                            <div class="mb-3">
                                <label for="description" class="form-label">Description *</label>
                                <textarea class="form-control" id="description" name="description" rows="4" required><%= complaint.getDescription() %></textarea>
                            </div>

                            <div class="mb-3">
                                <label for="resolution" class="form-label">Resolution Notes</label>
                                <textarea class="form-control" id="resolution" name="resolution" rows="3"><%= complaint.getResolution() != null ? complaint.getResolution() : "" %></textarea>
                            </div>

                            <div class="d-flex justify-content-between">
                                <a href="complaints" class="btn btn-secondary"><i class="bi bi-arrow-left"></i> Back</a>
                                <button type="submit" class="btn btn-warning"><i class="bi bi-check-circle"></i> Update Complaint</button>
                            </div>
                        </form>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
