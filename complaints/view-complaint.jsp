<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="com.rpcrm.model.Complaint" %>
<%
    if (session == null || session.getAttribute("userId") == null) { response.sendRedirect("login.jsp"); return; }
    Complaint c = (Complaint) request.getAttribute("complaint");
    if (c == null) { response.sendRedirect("complaints"); return; }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>View Complaint - RP Kigali CRM</title>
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
                    <div class="card-header bg-warning text-dark d-flex justify-content-between">
                        <h4 class="mb-0"><i class="bi bi-exclamation-triangle"></i> Complaint #<%= c.getComplaintId() %></h4>
                        <span class="badge bg-<%= "Open".equals(c.getStatus()) ? "danger" : "In Progress".equals(c.getStatus()) ? "warning" : "Resolved".equals(c.getStatus()) ? "success" : "secondary" %> fs-6"><%= c.getStatus() %></span>
                    </div>
                    <div class="card-body">
                        <h5><%= c.getSubject() %></h5>
                        <hr>
                        <div class="row mb-3">
                            <div class="col-md-3"><strong>Student:</strong><br><%= c.getStudentName() != null ? c.getStudentName() : "N/A" %></div>
                            <div class="col-md-3"><strong>Category:</strong><br><span class="badge bg-secondary"><%= c.getCategory() %></span></div>
                            <div class="col-md-3"><strong>Priority:</strong><br>
                                <span class="badge bg-<%= "Critical".equals(c.getPriority()) ? "danger" : "High".equals(c.getPriority()) ? "warning" : "info" %>"><%= c.getPriority() %></span>
                            </div>
                            <div class="col-md-3"><strong>Created:</strong><br><%= c.getCreatedAt() != null ? c.getCreatedAt().toString().substring(0, 16) : "N/A" %></div>
                        </div>
                        <hr>
                        <h6>Description:</h6>
                        <div class="p-3 bg-light rounded mb-3">
                            <p style="white-space: pre-wrap;"><%= c.getDescription() %></p>
                        </div>
                        <% if (c.getResolution() != null && !c.getResolution().isEmpty()) { %>
                            <h6>Resolution:</h6>
                            <div class="p-3 bg-success bg-opacity-10 rounded mb-3">
                                <p style="white-space: pre-wrap;"><%= c.getResolution() %></p>
                            </div>
                        <% } %>
                        <% if (c.getResolvedAt() != null) { %>
                            <p><strong>Resolved At:</strong> <%= c.getResolvedAt().toString().substring(0, 16) %></p>
                        <% } %>
                        <div class="mt-4 d-flex gap-2">
                            <a href="complaints" class="btn btn-secondary"><i class="bi bi-arrow-left"></i> Back</a>
                            <a href="complaints?action=edit&id=<%= c.getComplaintId() %>" class="btn btn-warning"><i class="bi bi-pencil"></i> Edit</a>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
