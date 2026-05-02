<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ page import="java.util.*, com.rpcrm.model.Student" %>
        <% // Check if user is logged in if (session==null || session.getAttribute("userId")==null) {
            response.sendRedirect("../login.jsp"); return; } String username=(String) session.getAttribute("username");
            String userRole=(String) session.getAttribute("userRole"); List<Student> students = (List<Student>)
                request.getAttribute("students");
                String searchKeyword = (String) request.getAttribute("searchKeyword");
                %>

                <!DOCTYPE html>
                <html lang="en">

                <head>
                    <meta charset="UTF-8">
                    <meta name="viewport" content="width=device-width, initial-scale=1.0">
                    <title>Students - RP Kigali CRM</title>
                    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css"
                        rel="stylesheet">
                    <link rel="stylesheet"
                        href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.0/font/bootstrap-icons.css">
                    <link rel="stylesheet" href="../css/styles.css">
                </head>

                <body>
                    <!-- Navigation Bar -->
                    <nav class="navbar navbar-expand-lg navbar-dark bg-primary">
                        <div class="container-fluid">
                            <a class="navbar-brand" href="../dashboard"><strong>RP Kigali CRM</strong></a>
                            <button class="navbar-toggler" type="button" data-bs-toggle="collapse"
                                data-bs-target="#navbarNav">
                                <span class="navbar-toggler-icon"></span>
                            </button>
                            <div class="collapse navbar-collapse" id="navbarNav">
                                <ul class="navbar-nav me-auto">
                                    <li class="nav-item">
                                        <a class="nav-link" href="../dashboard"><i class="bi bi-speedometer2"></i>
                                            Dashboard</a>
                                    </li>
                                    <li class="nav-item">
                                        <a class="nav-link active" href="../students"><i class="bi bi-people"></i>
                                            Students</a>
                                    </li>
                                    <% if ("Admin".equals(userRole) || "Admission Officer" .equals(userRole)) { %>
                                        <li class="nav-item">
                                            <a class="nav-link" href="../applicants"><i
                                                    class="bi bi-file-earmark-person"></i> Applicants</a>
                                        </li>
                                        <% } %>
                                            <% if ("Admin".equals(userRole) || "Manager" .equals(userRole)) { %>
                                                <li class="nav-item">
                                                    <a class="nav-link" href="../alumni"><i
                                                            class="bi bi-mortarboard"></i> Alumni</a>
                                                </li>
                                                <% } %>
                                </ul>
                                <ul class="navbar-nav">
                                    <li class="nav-item dropdown">
                                        <a class="nav-link dropdown-toggle" href="#" id="userDropdown" role="button"
                                            data-bs-toggle="dropdown">
                                            <i class="bi bi-person-circle"></i>
                                            <%= username %>
                                        </a>
                                        <ul class="dropdown-menu dropdown-menu-end">
                                            <li><a class="dropdown-item" href="../logout"><i
                                                        class="bi bi-box-arrow-right"></i> Logout</a></li>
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
                                <h2><i class="bi bi-people"></i> Student Management</h2>
                                <hr>
                            </div>
                        </div>

                        <!-- Action Bar -->
                        <div class="row mb-3">
                            <div class="col-md-6">
                                <% if ("Admin".equals(userRole) || "Manager".equals(userRole)) { %>
                                    <a href="../students?action=add" class="btn btn-primary">
                                        <i class="bi bi-plus-circle"></i> Add New Student
                                    </a>
                                <% } %>
                            </div>
                            <div class="col-md-6">
                                <form action="../students" method="get" class="d-flex">
                                    <input type="hidden" name="action" value="search">
                                    <input type="text" class="form-control me-2" name="keyword"
                                        placeholder="Search by name, email, or program..."
                                        value="<%= searchKeyword != null ? searchKeyword : \" \" %>">
                                    <button type="submit" class="btn btn-outline-primary">
                                        <i class="bi bi-search"></i> Search
                                    </button>
                                </form>
                            </div>
                        </div>

                        <!-- Students Table -->
                        <div class="card shadow-sm">
                            <div class="card-body">
                                <% if (students !=null && !students.isEmpty()) { %>
                                    <div class="mb-3">
                                        <input type="text" id="tableSearch" onkeyup="searchTable('tableSearch', 'dataTable')" class="form-control" placeholder="Live search/filter this table...">
                                    </div>
                                    <div class="table-responsive">
                                        <table class="table table-hover" id="dataTable">
                                            <thead class="table-primary">
                                                <tr>
                                                    <th>ID</th>
                                                    <th>Name</th>
                                                    <th>Email</th>
                                                    <th>Phone</th>
                                                    <th>Program</th>
                                                    <th>Year</th>
                                                    <th>Status</th>
                                                    <th>Actions</th>
                                                </tr>
                                            </thead>
                                            <tbody>
                                                <% for (Student student : students) { %>
                                                    <tr>
                                                        <td>
                                                            <%= student.getStudentId() %>
                                                        </td>
                                                        <td>
                                                            <%= student.getName() %>
                                                        </td>
                                                        <td>
                                                            <%= student.getEmail() %>
                                                        </td>
                                                        <td>
                                                            <%= student.getPhone() !=null ? student.getPhone() : "N/A"
                                                                %>
                                                        </td>
                                                        <td>
                                                            <%= student.getProgram() %>
                                                        </td>
                                                        <td>Year <%= student.getYear() %>
                                                        </td>
                                                        <td>
                                                            <% if ("Active".equals(student.getStatus())) { %>
                                                                <span class="badge bg-success">Active</span>
                                                                <% } else if ("Graduated".equals(student.getStatus())) {
                                                                    %>
                                                                    <span class="badge bg-info">Graduated</span>
                                                                    <% } else if
                                                                        ("Suspended".equals(student.getStatus())) { %>
                                                                        <span class="badge bg-danger">Suspended</span>
                                                                        <% } else { %>
                                                                            <span class="badge bg-secondary">
                                                                                <%= student.getStatus() %>
                                                                            </span>
                                                                            <% } %>
                                                        </td>
                                                        <td>
                                                            <% if ("Admin".equals(userRole) || "Manager".equals(userRole)) { %>
                                                                <a href="../students?action=edit&id=<%= student.getStudentId() %>"
                                                                    class="btn btn-sm btn-warning" title="Edit">
                                                                    <i class="bi bi-pencil"></i>
                                                                </a>
                                                                <button
                                                                    onclick="confirmDelete(<%= student.getStudentId() %>, '<%= student.getName() %>')"
                                                                    class="btn btn-sm btn-danger" title="Delete">
                                                                    <i class="bi bi-trash"></i>
                                                                </button>
                                                                <% } else { %>
                                                                    <span class="text-muted">View Only</span>
                                                                    <% } %>
                                                        </td>
                                                    </tr>
                                                    <% } %>
                                            </tbody>
                                        </table>
                                    </div>
                                    <% } else { %>
                                        <div class="alert alert-info text-center">
                                            <i class="bi bi-info-circle"></i> No students found.
                                            <% if (searchKeyword !=null) { %>
                                                <br><a href="../students" class="btn btn-sm btn-primary mt-2">Clear
                                                    Search</a>
                                                <% } %>
                                        </div>
                                        <% } %>
                            </div>
                        </div>
                    </div>

                    <!-- Delete Confirmation Form -->
                    <form id="deleteForm" action="../students" method="post" style="display: none;">
                        <input type="hidden" name="action" value="delete">
                        <input type="hidden" name="id" id="deleteId">
                    </form>

                    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
                    <script src="../js/script.js"></script>
                    <script>
                        function confirmDelete(id, name) {
                            if (confirm('Are you sure you want to delete student: ' + name + '?')) {
                                document.getElementById('deleteId').value = id;
                                document.getElementById('deleteForm').submit();
                            }
                        }
                    </script>
                </body>

                </html>