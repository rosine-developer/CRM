<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ page import="java.util.*" %>
        <% // Check if user is logged in if (session==null || session.getAttribute("userId")==null) {
            response.sendRedirect("login.jsp"); return; } String username=(String) session.getAttribute("username");
            String userRole=(String) session.getAttribute("userRole"); Integer totalStudents=(Integer)
            request.getAttribute("totalStudents"); Integer pendingApplicants=(Integer)
            request.getAttribute("pendingApplicants"); Integer totalAlumni=(Integer)
            request.getAttribute("totalAlumni"); %>
            <!DOCTYPE html>
            <html lang="en">

            <head>
                <meta charset="UTF-8">
                <meta name="viewport" content="width=device-width, initial-scale=1.0">
                <title>Dashboard - RP Kigali CRM</title>
                <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
                <link rel="stylesheet"
                    href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.0/font/bootstrap-icons.css">
                <link rel="stylesheet" href="css/styles.css">
            </head>

            <body>
                <!-- Navigation Bar -->
                <nav class="navbar navbar-expand-lg navbar-dark bg-primary">
                    <div class="container-fluid">
                        <a class="navbar-brand" href="dashboard">
                            <strong>RP Kigali CRM</strong>
                        </a>
                        <button class="navbar-toggler" type="button" data-bs-toggle="collapse"
                            data-bs-target="#navbarNav">
                            <span class="navbar-toggler-icon"></span>
                        </button>
                        <div class="collapse navbar-collapse" id="navbarNav">
                            <ul class="navbar-nav me-auto">
                                <li class="nav-item">
                                    <a class="nav-link active" href="dashboard">
                                        <i class="bi bi-speedometer2"></i> Dashboard
                                    </a>
                                </li>
                                <% if ("Admin".equals(userRole) || "Staff" .equals(userRole)) { %>
                                    <li class="nav-item">
                                        <a class="nav-link" href="students">
                                            <i class="bi bi-people"></i> Students
                                        </a>
                                    </li>
                                    <li class="nav-item">
                                        <a class="nav-link" href="departments">
                                            <i class="bi bi-building"></i> Departments
                                        </a>
                                    </li>
                                    <% } %>
                                        <% if ("Admin".equals(userRole) || "Admission Officer" .equals(userRole)) { %>
                                            <li class="nav-item">
                                                <a class="nav-link" href="applicants">
                                                    <i class="bi bi-file-earmark-person"></i> Applicants
                                                </a>
                                            </li>
                                            <% } %>
                                                <% if ("Admin".equals(userRole) || "Manager" .equals(userRole)) { %>
                                                    <li class="nav-item">
                                                        <a class="nav-link" href="alumni">
                                                            <i class="bi bi-mortarboard"></i> Alumni
                                                        </a>
                                                    </li>
                                                    <% } %>
                            </ul>
                            <ul class="navbar-nav">
                                <li class="nav-item dropdown">
                                    <a class="nav-link dropdown-toggle" href="#" id="userDropdown" role="button"
                                        data-bs-toggle="dropdown">
                                        <i class="bi bi-person-circle"></i>
                                        <%= username %> (<%= userRole %>)
                                    </a>
                                    <ul class="dropdown-menu dropdown-menu-end">
                                        <li><a class="dropdown-item" href="logout">
                                                <i class="bi bi-box-arrow-right"></i> Logout
                                            </a></li>
                                    </ul>
                                </li>
                            </ul>
                        </div>
                    </div>
                </nav>

                <!-- Main Content -->
                <div class="container mt-4">
                    <div class="row">
                        <div class="col-12">
                            <h2>Welcome, <%= username %>!</h2>
                            <p class="text-muted">Role: <%= userRole %>
                            </p>
                            <hr>
                        </div>
                    </div>

                    <!-- Summary Cards -->
                    <div class="row g-4 mt-2">
                        <% if ("Admin".equals(userRole) || "Staff" .equals(userRole)) { %>
                            <div class="col-md-4">
                                <div class="card border-primary shadow-sm">
                                    <div class="card-body text-center">
                                        <i class="bi bi-people fs-1 text-primary"></i>
                                        <h3 class="mt-3">
                                            <%= totalStudents !=null ? totalStudents : 0 %>
                                        </h3>
                                        <p class="text-muted">Active Students</p>
                                        <a href="students" class="btn btn-primary btn-sm">View Students</a>
                                    </div>
                                </div>
                            </div>
                            <% } %>

                                <% if ("Admin".equals(userRole) || "Admission Officer" .equals(userRole)) { %>
                                    <div class="col-md-4">
                                        <div class="card border-warning shadow-sm">
                                            <div class="card-body text-center">
                                                <i class="bi bi-file-earmark-person fs-1 text-warning"></i>
                                                <h3 class="mt-3">
                                                    <%= pendingApplicants !=null ? pendingApplicants : 0 %>
                                                </h3>
                                                <p class="text-muted">Pending Applicants</p>
                                                <a href="applicants?action=pending"
                                                    class="btn btn-warning btn-sm">Review Applicants</a>
                                            </div>
                                        </div>
                                    </div>
                                    <% } %>

                                        <% if ("Admin".equals(userRole) || "Manager" .equals(userRole)) { %>
                                            <div class="col-md-4">
                                                <div class="card border-success shadow-sm">
                                                    <div class="card-body text-center">
                                                        <i class="bi bi-mortarboard fs-1 text-success"></i>
                                                        <h3 class="mt-3">
                                                            <%= totalAlumni !=null ? totalAlumni : 0 %>
                                                        </h3>
                                                        <p class="text-muted">Total Alumni</p>
                                                        <a href="alumni" class="btn btn-success btn-sm">View Alumni</a>
                                                    </div>
                                                </div>
                                            </div>
                                            <% } %>
                    </div>

                    <!-- Quick Actions -->
                    <div class="row mt-5">
                        <div class="col-12">
                            <h4>Quick Actions</h4>
                            <hr>
                        </div>
                    </div>

                    <div class="row g-3">
                        <% if ("Admin".equals(userRole)) { %>
                            <div class="col-md-3">
                                <a href="students?action=add" class="btn btn-outline-primary w-100">
                                    <i class="bi bi-plus-circle"></i> Add Student
                                </a>
                            </div>
                            <div class="col-md-3">
                                <a href="applicants?action=add" class="btn btn-outline-warning w-100">
                                    <i class="bi bi-plus-circle"></i> Add Applicant
                                </a>
                            </div>
                            <div class="col-md-3">
                                <a href="alumni?action=add" class="btn btn-outline-success w-100">
                                    <i class="bi bi-plus-circle"></i> Add Alumni
                                </a>
                            </div>
                            <% } else if ("Admission Officer".equals(userRole)) { %>
                                <div class="col-md-4">
                                    <a href="applicants?action=add" class="btn btn-outline-warning w-100">
                                        <i class="bi bi-plus-circle"></i> Add Applicant
                                    </a>
                                </div>
                                <div class="col-md-4">
                                    <a href="applicants?action=pending" class="btn btn-outline-info w-100">
                                        <i class="bi bi-clock-history"></i> Pending Applications
                                    </a>
                                </div>
                                <% } %>
                    </div>
                </div>

                <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
            </body>

            </html>