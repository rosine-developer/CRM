<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.*, com.rpcrm.model.User" %>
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
    List<User> userList = (List<User>) request.getAttribute("userList");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Users - RP Kigali CRM</title>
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
                    <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/departments"><i class="bi bi-building"></i> Departments</a></li>
                    <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/applicants"><i class="bi bi-file-earmark-person"></i> Applicants</a></li>
                    <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/alumni"><i class="bi bi-mortarboard"></i> Alumni</a></li>
                    <li class="nav-item"><a class="nav-link active" href="${pageContext.request.contextPath}/users"><i class="bi bi-person-gear"></i> Users</a></li>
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
        <h2><i class="bi bi-person-gear"></i> User Management</h2>
        <hr>

        <% if (request.getAttribute("successMessage") != null) { %>
            <div class="alert alert-success alert-dismissible fade show" role="alert">
                <%= request.getAttribute("successMessage") %>
                <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
            </div>
        <% } %>

        <% if (request.getAttribute("errorMessage") != null) { %>
            <div class="alert alert-danger alert-dismissible fade show" role="alert">
                <%= request.getAttribute("errorMessage") %>
                <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
            </div>
        <% } %>

        <div class="row mb-3">
            <div class="col-md-12">
                <a href="${pageContext.request.contextPath}/users?action=add" class="btn btn-dark"><i class="bi bi-plus-circle"></i> Add User</a>
            </div>
        </div>

        <div class="card shadow-sm">
            <div class="card-body">
                <% if (userList != null && !userList.isEmpty()) { %>
                    <div class="mb-3">
                        <input type="text" id="tableSearch" onkeyup="searchTable('tableSearch', 'dataTable')" class="form-control" placeholder="Live search/filter this table...">
                    </div>
                    <div class="table-responsive">
                        <table class="table table-hover" id="dataTable">
                            <thead class="table-dark">
                                <tr>
                                    <th>ID</th>
                                    <th>Username</th>
                                    <th>Email</th>
                                    <th>Role</th>
                                    <th>Created At</th>
                                    <th>Actions</th>
                                </tr>
                            </thead>
                            <tbody>
                                <% for (User user : userList) { %>
                                    <tr>
                                        <td><%= user.getUserId() %></td>
                                        <td><%= user.getUsername() %></td>
                                        <td><%= user.getEmail() %></td>
                                        <td>
                                            <% if ("Admin".equals(user.getRole())) { %>
                                                <span class="badge bg-danger"><%= user.getRole() %></span>
                                            <% } else if ("Manager".equals(user.getRole())) { %>
                                                <span class="badge bg-primary"><%= user.getRole() %></span>
                                            <% } else if ("Staff".equals(user.getRole())) { %>
                                                <span class="badge bg-info text-dark"><%= user.getRole() %></span>
                                            <% } else { %>
                                                <span class="badge bg-secondary"><%= user.getRole() %></span>
                                            <% } %>
                                        </td>
                                        <td><%= user.getCreatedAt() %></td>
                                        <td>
                                            <a href="${pageContext.request.contextPath}/users?action=edit&id=<%= user.getUserId() %>" class="btn btn-sm btn-warning" title="Edit">
                                                <i class="bi bi-pencil"></i>
                                            </a>
                                            <button onclick="confirmDelete(<%= user.getUserId() %>, '<%= user.getUsername() %>')" class="btn btn-sm btn-danger" title="Delete">
                                                <i class="bi bi-trash"></i>
                                            </button>
                                        </td>
                                    </tr>
                                <% } %>
                            </tbody>
                        </table>
                    </div>
                <% } else { %>
                    <div class="alert alert-info text-center">
                        <i class="bi bi-info-circle"></i> No users found.
                    </div>
                <% } %>
            </div>
        </div>
    </div>

    <form id="deleteForm" action="${pageContext.request.contextPath}/users" method="post" style="display: none;">
        <input type="hidden" name="action" value="delete">
        <input type="hidden" name="id" id="deleteId">
    </form>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <script src="${pageContext.request.contextPath}/js/script.js"></script>
    <script>
        function confirmDelete(id, username) {
            if (confirm('Delete user "' + username + '"?')) {
                document.getElementById('deleteId').value = id;
                document.getElementById('deleteForm').submit();
            }
        }
    </script>
</body>
</html>
