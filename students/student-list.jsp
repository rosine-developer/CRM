<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ page import="java.util.*" %>
        <%@ page import="com.rpcrm.model.Student" %>
            <% if (session==null || session.getAttribute("userId")==null) { response.sendRedirect("login.jsp"); return;
                } String username=(String) session.getAttribute("username"); String userRole=(String)
                session.getAttribute("userRole"); List<Student> students =
                (List<Student>) request.getAttribute("students");
                    String searchKeyword =
                    (String) request.getAttribute("searchKeyword");
                    String ctx = request.getContextPath();
                    %>

                    <!DOCTYPE html>
                    <html lang="en">

                    <head>
                        <meta charset="UTF-8">
                        <title>Students</title>
                        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css"
                            rel="stylesheet">
                        <link rel="stylesheet"
                            href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.0/font/bootstrap-icons.css">
                        <link rel="stylesheet" href="<%= ctx %>/css/styles.css">
                    </head>

                    <body>
                        <nav class="navbar navbar-expand-lg navbar-dark bg-primary">
                            <div class="container-fluid">
                                <a class="navbar-brand" href="<%= ctx %>/dashboard">
                                    <strong>RP Kigali CRM</strong>
                                </a>
                                <div class="collapse navbar-collapse">
                                    <ul class="navbar-nav me-auto">
                                        <li class="nav-item">
                                            <a class="nav-link" href="<%= ctx %>/dashboard">
                                                Dashboard
                                            </a>
                                        </li>
                                        <li class="nav-item">
                                            <a class="nav-link active" href="<%= ctx %>/students">
                                                Students
                                            </a>
                                        </li>
                                        <% if ("Admin".equals(userRole)) { %>
                                            <li class="nav-item">
                                                <a class="nav-link" href="<%= ctx %>/applicants">
                                                    Applicants
                                                </a>
                                            </li>
                                            <% } %>
                                    </ul>
                                    <ul class="navbar-nav">
                                        <li class="nav-item">
                                            <span class="nav-link">
                                                <%= username %>
                                            </span>
                                        </li>
                                        <li class="nav-item">
                                            <a class="nav-link" href="<%= ctx %>/logout">
                                                Logout
                                            </a>
                                        </li>
                                    </ul>
                                </div>
                            </div>
                        </nav>

                        <div class="container mt-4">
                            <h2>Student Management</h2>

                            <div class="mb-3 d-flex gap-2">
                                <div class="col-md-6">
                                    <% if ("Admin".equals(userRole) || "Manager".equals(userRole)) { %>
                                        <a href="<%= ctx %>/students?action=add" class="btn btn-primary">
                                            <i class="bi bi-plus-circle"></i> Add New Student
                                        </a>
                                    <% } %>
                                </div>
                                <% if ("Staff".equals(userRole)) { %>
                                    <a href="<%= ctx %>/students?action=enroll" class="btn btn-success">
                                        <i class="bi bi-person-plus"></i> Enroll New Student
                                    </a>
                                <% } %>
                            </div>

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
                                                        <th>Program</th>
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
                                                                <%= student.getProgram() %>
                                                            </td>
                                                            <td>
                                                                <%= student.getStatus() %>
                                                            </td>
                                                            <td>
                                                            <% if ("Admin".equals(userRole) || "Manager".equals(userRole)) { %>
                                                                <a href="<%= ctx %>/students?action=edit&id=<%= student.getStudentId() %>"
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
                                            <div class="alert alert-info">
                                                No students found.
                                            </div>
                                            <% } %>
                                </div>
                            </div>
                        </div>

                        <form id="deleteForm" action="<%= ctx %>/students" method="post" style="display: none;">
                            <input type="hidden" name="action" value="delete">
                            <input type="hidden" name="id" id="deleteId">
                        </form>

                        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
                        <script src="<%= ctx %>/js/script.js"></script>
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