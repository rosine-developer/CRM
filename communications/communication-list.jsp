<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.*, com.rpcrm.model.Communication" %>
<%
    if (session == null || session.getAttribute("userId") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    String username = (String) session.getAttribute("username");
    String userRole = (String) session.getAttribute("userRole");
    List<Communication> communications = (List<Communication>) request.getAttribute("communications");
    String typeFilter = (String) request.getAttribute("typeFilter");
    if (communications == null) communications = new ArrayList<>();
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Communications - RP Kigali CRM</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.0/font/bootstrap-icons.css">
    <link rel="stylesheet" href="css/styles.css">
</head>
<body>
    <!-- Navigation Bar -->
    <nav class="navbar navbar-expand-lg navbar-dark bg-primary">
        <div class="container-fluid">
            <a class="navbar-brand" href="dashboard"><strong>RP Kigali CRM</strong></a>
            <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
                <span class="navbar-toggler-icon"></span>
            </button>
            <div class="collapse navbar-collapse" id="navbarNav">
                <ul class="navbar-nav me-auto">
                    <li class="nav-item"><a class="nav-link" href="dashboard"><i class="bi bi-speedometer2"></i> Dashboard</a></li>
                    <li class="nav-item"><a class="nav-link active" href="communications"><i class="bi bi-envelope"></i> Communications</a></li>
                </ul>
                <ul class="navbar-nav">
                    <li class="nav-item dropdown">
                        <a class="nav-link dropdown-toggle" href="#" id="userDropdown" role="button" data-bs-toggle="dropdown">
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
            <h2><i class="bi bi-envelope text-primary"></i> Communications</h2>
            <a href="communications?action=add" class="btn btn-primary">
                <i class="bi bi-plus-circle"></i> New Message
            </a>
        </div>

        <!-- Filter -->
        <div class="card mb-4">
            <div class="card-body">
                <form method="get" action="communications" class="row g-3 align-items-end">
                    <div class="col-md-4">
                        <label class="form-label">Filter by Type</label>
                        <select name="type" class="form-select">
                            <option value="">All Types</option>
                            <option value="Exam" <%= "Exam".equals(typeFilter) ? "selected" : "" %>>Exam</option>
                            <option value="Fee" <%= "Fee".equals(typeFilter) ? "selected" : "" %>>Fee</option>
                            <option value="Event" <%= "Event".equals(typeFilter) ? "selected" : "" %>>Event</option>
                            <option value="General" <%= "General".equals(typeFilter) ? "selected" : "" %>>General</option>
                            <option value="Urgent" <%= "Urgent".equals(typeFilter) ? "selected" : "" %>>Urgent</option>
                        </select>
                    </div>
                    <div class="col-md-2">
                        <button type="submit" class="btn btn-outline-primary w-100">Filter</button>
                    </div>
                </form>
            </div>
        </div>

        <!-- Communications Table -->
        <div class="card">
            <div class="card-body">
                <div class="table-responsive">
                    <table class="table table-hover">
                        <thead class="table-dark">
                            <tr>
                                <th>#</th>
                                <th>Subject</th>
                                <th>Type</th>
                                <th>Target</th>
                                <th>Status</th>
                                <th>Sent At</th>
                                <th>Actions</th>
                            </tr>
                        </thead>
                        <tbody>
                            <% if (communications.isEmpty()) { %>
                                <tr><td colspan="7" class="text-center text-muted">No communications found</td></tr>
                            <% } else { for (Communication c : communications) { %>
                                <tr>
                                    <td><%= c.getCommId() %></td>
                                    <td><%= c.getSubject() %></td>
                                    <td>
                                        <span class="badge bg-<%= "Urgent".equals(c.getCommType()) ? "danger" : "Exam".equals(c.getCommType()) ? "warning" : "Fee".equals(c.getCommType()) ? "info" : "Event".equals(c.getCommType()) ? "success" : "secondary" %>">
                                            <%= c.getCommType() %>
                                        </span>
                                    </td>
                                    <td><%= c.getTargetAudience() %></td>
                                    <td><span class="badge bg-<%= "Sent".equals(c.getStatus()) ? "success" : "secondary" %>"><%= c.getStatus() %></span></td>
                                    <td><%= c.getSentAt() != null ? c.getSentAt().toString().substring(0, 16) : "" %></td>
                                    <td>
                                        <a href="communications?action=view&id=<%= c.getCommId() %>" class="btn btn-sm btn-outline-info"><i class="bi bi-eye"></i></a>
                                        <form method="post" action="communications" style="display:inline" onsubmit="return confirm('Delete this message?')">
                                            <input type="hidden" name="action" value="delete">
                                            <input type="hidden" name="id" value="<%= c.getCommId() %>">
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
