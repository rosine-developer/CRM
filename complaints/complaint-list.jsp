<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.*, com.rpcrm.model.Complaint" %>
<%
    if (session == null || session.getAttribute("userId") == null) { response.sendRedirect("login.jsp"); return; }
    String username = (String) session.getAttribute("username");
    String userRole = (String) session.getAttribute("userRole");
    List<Complaint> complaints = (List<Complaint>) request.getAttribute("complaints");
    String statusFilter = (String) request.getAttribute("statusFilter");
    if (complaints == null) complaints = new ArrayList<>();
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Student Support - RP Kigali CRM</title>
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
                    <li class="nav-item"><a class="nav-link active" href="complaints"><i class="bi bi-exclamation-triangle"></i> Support</a></li>
                </ul>
                <ul class="navbar-nav">
                    <li class="nav-item dropdown">
                        <a class="nav-link dropdown-toggle" href="#" data-bs-toggle="dropdown">
                            <i class="bi bi-person-circle"></i> <%= username %> (<%= userRole %>)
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
            <h2><i class="bi bi-exclamation-triangle text-warning"></i> Student Support & Complaints</h2>
            <a href="complaints?action=add" class="btn btn-primary"><i class="bi bi-plus-circle"></i> New Complaint</a>
        </div>

        <!-- Filter -->
        <div class="card mb-4">
            <div class="card-body">
                <form method="get" action="complaints" class="row g-3 align-items-end">
                    <div class="col-md-4">
                        <label class="form-label">Filter by Status</label>
                        <select name="status" class="form-select">
                            <option value="">All Status</option>
                            <option value="Open" <%= "Open".equals(statusFilter) ? "selected" : "" %>>Open</option>
                            <option value="In Progress" <%= "In Progress".equals(statusFilter) ? "selected" : "" %>>In Progress</option>
                            <option value="Resolved" <%= "Resolved".equals(statusFilter) ? "selected" : "" %>>Resolved</option>
                            <option value="Closed" <%= "Closed".equals(statusFilter) ? "selected" : "" %>>Closed</option>
                        </select>
                    </div>
                    <div class="col-md-2">
                        <button type="submit" class="btn btn-outline-primary w-100">Filter</button>
                    </div>
                </form>
            </div>
        </div>

        <!-- Complaints Table -->
        <div class="card">
            <div class="card-body">
                <div class="table-responsive">
                    <table class="table table-hover">
                        <thead class="table-dark">
                            <tr>
                                <th>#</th>
                                <th>Student</th>
                                <th>Category</th>
                                <th>Subject</th>
                                <th>Priority</th>
                                <th>Status</th>
                                <th>Created</th>
                                <th>Actions</th>
                            </tr>
                        </thead>
                        <tbody>
                            <% if (complaints.isEmpty()) { %>
                                <tr><td colspan="8" class="text-center text-muted">No complaints found</td></tr>
                            <% } else { for (Complaint c : complaints) { %>
                                <tr>
                                    <td><%= c.getComplaintId() %></td>
                                    <td><%= c.getStudentName() != null ? c.getStudentName() : "N/A" %></td>
                                    <td><span class="badge bg-secondary"><%= c.getCategory() %></span></td>
                                    <td><%= c.getSubject() %></td>
                                    <td>
                                        <span class="badge bg-<%= "Critical".equals(c.getPriority()) ? "danger" : "High".equals(c.getPriority()) ? "warning" : "Medium".equals(c.getPriority()) ? "info" : "secondary" %>">
                                            <%= c.getPriority() %>
                                        </span>
                                    </td>
                                    <td>
                                        <span class="badge bg-<%= "Open".equals(c.getStatus()) ? "danger" : "In Progress".equals(c.getStatus()) ? "warning" : "Resolved".equals(c.getStatus()) ? "success" : "secondary" %>">
                                            <%= c.getStatus() %>
                                        </span>
                                    </td>
                                    <td><%= c.getCreatedAt() != null ? c.getCreatedAt().toString().substring(0, 10) : "" %></td>
                                    <td>
                                        <a href="complaints?action=view&id=<%= c.getComplaintId() %>" class="btn btn-sm btn-outline-info" title="View"><i class="bi bi-eye"></i></a>
                                        <a href="complaints?action=edit&id=<%= c.getComplaintId() %>" class="btn btn-sm btn-outline-warning" title="Edit"><i class="bi bi-pencil"></i></a>
                                        <form method="post" action="complaints" style="display:inline" onsubmit="return confirm('Delete this complaint?')">
                                            <input type="hidden" name="action" value="delete">
                                            <input type="hidden" name="id" value="<%= c.getComplaintId() %>">
                                            <button type="submit" class="btn btn-sm btn-outline-danger" title="Delete"><i class="bi bi-trash"></i></button>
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
