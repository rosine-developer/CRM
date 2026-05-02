<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.*, com.rpcrm.model.Activity" %>
<%
    if (session == null || session.getAttribute("userId") == null) {
        response.sendRedirect("../login.jsp");
        return;
    }
    String username = (String) session.getAttribute("username");
    String userRole = (String) session.getAttribute("userRole");
    if (!"Admin".equals(userRole) && !"Manager".equals(userRole)) {
        response.sendRedirect("../dashboard");
        return;
    }
    
    List<Activity> dailyLogs = (List<Activity>) request.getAttribute("dailyLogs");
    String reportDate = (String) request.getAttribute("reportDate");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Daily System Report - RP Kigali CRM</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.0/font/bootstrap-icons.css">
</head>
<body>
    <nav class="navbar navbar-expand-lg navbar-dark bg-primary">
        <div class="container-fluid">
            <a class="navbar-brand" href="${pageContext.request.contextPath}/dashboard"><strong>RP Kigali CRM</strong></a>
            <div class="collapse navbar-collapse">
                <ul class="navbar-nav me-auto">
                    <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/dashboard"><i class="bi bi-speedometer2"></i> Dashboard</a></li>
                    <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/students"><i class="bi bi-people"></i> Students</a></li>
                    <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/applicants"><i class="bi bi-file-earmark-person"></i> Applicants</a></li>
                    <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/alumni"><i class="bi bi-mortarboard"></i> Alumni</a></li>
                    <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/users"><i class="bi bi-person-gear"></i> Users</a></li>
                    <li class="nav-item"><a class="nav-link active" href="${pageContext.request.contextPath}/reports"><i class="bi bi-clipboard-data"></i> Daily Report</a></li>
                </ul>
                <ul class="navbar-nav">
                    <li class="nav-item dropdown">
                        <a class="nav-link dropdown-toggle" href="#" role="button" data-bs-toggle="dropdown">
                            <i class="bi bi-person-circle"></i> <%= username %>
                        </a>
                        <ul class="dropdown-menu dropdown-menu-end">
                            <li><a class="dropdown-item" href="${pageContext.request.contextPath}/logout"><i class="bi bi-box-arrow-right"></i> Logout</a></li>
                        </ul>
                    </li>
                </ul>
            </div>
        </div>
    </nav>

    <div class="container mt-4">
        <h2><i class="bi bi-journal-text"></i> System Activity - Daily Report</h2>
        <hr>

        <div class="row mb-3">
            <div class="col-md-6">
                <form action="${pageContext.request.contextPath}/reports" method="get" class="d-flex">
                    <input type="date" class="form-control me-2" name="date" value="<%= reportDate %>" required>
                    <button type="submit" class="btn btn-primary"><i class="bi bi-search"></i> Generate Report</button>
                    <button type="button" class="btn btn-outline-success ms-2" onclick="window.print()">
                        <i class="bi bi-printer"></i> Print
                    </button>
                </form>
            </div>
        </div>

        <div class="card shadow-sm">
            <div class="card-body">
                <% if (dailyLogs != null && !dailyLogs.isEmpty()) { %>
                    <div class="mb-3">
                        <input type="text" id="tableSearch" onkeyup="searchTable('tableSearch', 'dataTable')" class="form-control" placeholder="Search report...">
                    </div>
                    <div class="table-responsive">
                        <table class="table table-striped table-hover" id="dataTable">
                            <thead class="table-dark">
                                <tr>
                                    <th>Timestamp</th>
                                    <th>User</th>
                                    <th>Action</th>
                                    <th>Details</th>
                                </tr>
                            </thead>
                            <tbody>
                                <% for (Activity log : dailyLogs) { %>
                                    <tr>
                                        <td><%= log.getCreatedAt() %></td>
                                        <td><%= log.getUsername() %> (ID: <%= log.getUserId() %>)</td>
                                        <td>
                                            <span class="badge bg-secondary"><%= log.getAction() %></span>
                                        </td>
                                        <td><%= log.getDetails() %></td>
                                    </tr>
                                <% } %>
                            </tbody>
                        </table>
                    </div>
                <% } else { %>
                    <div class="alert alert-info text-center">
                        <i class="bi bi-info-circle"></i> No activities logged for <%= reportDate %>.
                    </div>
                <% } %>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <script src="${pageContext.request.contextPath}/js/script.js"></script>
</body>
</html>
