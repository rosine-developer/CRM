<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="com.rpcrm.model.Communication" %>
<%
    if (session == null || session.getAttribute("userId") == null) { response.sendRedirect("login.jsp"); return; }
    Communication comm = (Communication) request.getAttribute("communication");
    if (comm == null) { response.sendRedirect("communications"); return; }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>View Communication - RP Kigali CRM</title>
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
                    <div class="card-header bg-primary text-white d-flex justify-content-between align-items-center">
                        <h4 class="mb-0"><i class="bi bi-envelope-open"></i> Communication Details</h4>
                        <span class="badge bg-<%= "Urgent".equals(comm.getCommType()) ? "danger" : "Exam".equals(comm.getCommType()) ? "warning" : "Fee".equals(comm.getCommType()) ? "info" : "Event".equals(comm.getCommType()) ? "success" : "secondary" %> fs-6">
                            <%= comm.getCommType() %>
                        </span>
                    </div>
                    <div class="card-body">
                        <h5 class="card-title"><%= comm.getSubject() %></h5>
                        <hr>
                        <div class="row mb-3">
                            <div class="col-md-4"><strong>Target:</strong> <%= comm.getTargetAudience() %></div>
                            <div class="col-md-4"><strong>Status:</strong> <span class="badge bg-success"><%= comm.getStatus() %></span></div>
                            <div class="col-md-4"><strong>Sent:</strong> <%= comm.getSentAt() != null ? comm.getSentAt().toString().substring(0, 16) : "N/A" %></div>
                        </div>
                        <hr>
                        <div class="p-3 bg-light rounded">
                            <p style="white-space: pre-wrap;"><%= comm.getMessage() %></p>
                        </div>
                        <div class="mt-4">
                            <a href="communications" class="btn btn-secondary"><i class="bi bi-arrow-left"></i> Back to List</a>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
