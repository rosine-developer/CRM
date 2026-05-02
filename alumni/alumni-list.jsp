<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ page import="java.util.*, com.rpcrm.model.Alumni" %>
        <% if (session==null || session.getAttribute("userId")==null) { response.sendRedirect("../login.jsp"); return; }
            String username=(String) session.getAttribute("username"); String userRole=(String)
            session.getAttribute("userRole"); List<Alumni> alumniList = (List<Alumni>)
                request.getAttribute("alumniList");
                String yearFilter = (String) request.getAttribute("yearFilter");
                %>
                <!DOCTYPE html>
                <html lang="en">

                <head>
                    <meta charset="UTF-8">
                    <meta name="viewport" content="width=device-width, initial-scale=1.0">
                    <title>Alumni - RP Kigali CRM</title>
                    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css"
                        rel="stylesheet">
                    <link rel="stylesheet"
                        href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.0/font/bootstrap-icons.css">
                </head>

                <body>
                    <nav class="navbar navbar-expand-lg navbar-dark bg-primary">
                        <div class="container-fluid">
                            <a class="navbar-brand" href="${pageContext.request.contextPath}/dashboard"><strong>RP
                                    Kigali CRM</strong></a>
                            <div class="collapse navbar-collapse">
                                <ul class="navbar-nav me-auto">
                                    <li class="nav-item"><a class="nav-link"
                                            href="${pageContext.request.contextPath}/dashboard"><i
                                                class="bi bi-speedometer2"></i> Dashboard</a></li>
                                    <% if ("Admin".equals(userRole) || "Staff" .equals(userRole)) { %>
                                        <li class="nav-item"><a class="nav-link"
                                                href="${pageContext.request.contextPath}/students"><i
                                                    class="bi bi-people"></i> Students</a></li>
                                        <% } %>
                                            <% if ("Admin".equals(userRole) || "Admission Officer" .equals(userRole)) {
                                                %>
                                                <li class="nav-item"><a class="nav-link"
                                                        href="${pageContext.request.contextPath}/applicants"><i
                                                            class="bi bi-file-earmark-person"></i> Applicants</a></li>
                                                <% } %>
                                                    <li class="nav-item"><a class="nav-link active"
                                                            href="${pageContext.request.contextPath}/alumni"><i
                                                                class="bi bi-mortarboard"></i> Alumni</a></li>
                                </ul>
                                <ul class="navbar-nav">
                                    <li class="nav-item dropdown">
                                        <a class="nav-link dropdown-toggle" href="#" role="button"
                                            data-bs-toggle="dropdown">
                                            <i class="bi bi-person-circle"></i>
                                            <%= username %>
                                        </a>
                                        <ul class="dropdown-menu dropdown-menu-end">
                                            <li><a class="dropdown-item"
                                                    href="${pageContext.request.contextPath}/logout"><i
                                                        class="bi bi-box-arrow-right"></i> Logout</a></li>
                                        </ul>
                                    </li>
                                </ul>
                            </div>
                        </div>
                    </nav>

                    <div class="container mt-4">
                        <h2><i class="bi bi-mortarboard"></i> Alumni Management</h2>
                        <hr>

                        <div class="row mb-3">
                            <div class="col-md-6">
                                <% if ("Admin".equals(userRole) || "Manager".equals(userRole)) { %>
                                    <a href="${pageContext.request.contextPath}/alumni?action=add"
                                        class="btn btn-success"><i class="bi bi-plus-circle"></i> Add Alumni</a>
                                    <% } %>
                            </div>
                            <div class="col-md-6">
                                <form action="${pageContext.request.contextPath}/alumni" method="get" class="d-flex">
                                    <input type="number" class="form-control me-2" name="year"
                                        placeholder="Filter by year..."
                                        value="<%= yearFilter != null ? yearFilter : "" %>" min="2000" max="2030">
                                    <button type="submit" class="btn btn-outline-success"><i class="bi bi-filter"></i>
                                        Filter</button>
                                </form>
                            </div>
                        </div>

                        <div class="card shadow-sm">
                            <div class="card-body">
                                <% if (alumniList !=null && !alumniList.isEmpty()) { %>
                                    <div class="mb-3">
                                        <input type="text" id="tableSearch" onkeyup="searchTable('tableSearch', 'dataTable')" class="form-control" placeholder="Live search/filter this table...">
                                    </div>
                                    <div class="table-responsive">
                                        <table class="table table-hover" id="dataTable">
                                            <thead class="table-success">
                                                <tr>
                                                    <th>ID</th>
                                                    <th>Name</th>
                                                    <th>Email</th>
                                                    <th>Phone</th>
                                                    <th>Program</th>
                                                    <th>Graduation Year</th>
                                                    <th>Job Status</th>
                                                    <th>Current Employer</th>
                                                    <th>Actions</th>
                                                </tr>
                                            </thead>
                                            <tbody>
                                                <% for (Alumni alumni : alumniList) { %>
                                                    <tr>
                                                        <td>
                                                            <%= alumni.getAlumniId() %>
                                                        </td>
                                                        <td>
                                                            <%= alumni.getName() %>
                                                        </td>
                                                        <td>
                                                            <%= alumni.getEmail() %>
                                                        </td>
                                                        <td>
                                                            <%= alumni.getPhone() !=null ? alumni.getPhone() : "N/A" %>
                                                        </td>
                                                        <td>
                                                            <%= alumni.getProgram() %>
                                                        </td>
                                                        <td>
                                                            <%= alumni.getGraduationYear() %>
                                                        </td>
                                                        <td>
                                                            <% if ("Employed".equals(alumni.getJobStatus())) { %>
                                                                <span class="badge bg-success">Employed</span>
                                                                <% } else if
                                                                    ("Self-Employed".equals(alumni.getJobStatus())) { %>
                                                                    <span class="badge bg-info">Self-Employed</span>
                                                                    <% } else if
                                                                        ("Unemployed".equals(alumni.getJobStatus())) {
                                                                        %>
                                                                        <span
                                                                            class="badge bg-warning text-dark">Unemployed</span>
                                                                        <% } else { %>
                                                                            <span class="badge bg-primary">
                                                                                <%= alumni.getJobStatus() %>
                                                                            </span>
                                                                            <% } %>
                                                        </td>
                                                        <td>
                                                            <%= alumni.getCurrentEmployer() !=null ?
                                                                alumni.getCurrentEmployer() : "N/A" %>
                                                        </td>
                                                        <td>
                                                            <% if ("Admin".equals(userRole) || "Manager".equals(userRole)) { %>
                                                                <a href="${pageContext.request.contextPath}/alumni?action=edit&id=<%= alumni.getAlumniId() %>"
                                                                    class="btn btn-sm btn-warning" title="Edit">
                                                                    <i class="bi bi-pencil"></i>
                                                                </a>
                                                                <button
                                                                    onclick="confirmDelete(<%= alumni.getAlumniId() %>, '<%= alumni.getName() %>')"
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
                                            <i class="bi bi-info-circle"></i> No alumni found.
                                            <% if (yearFilter !=null) { %>
                                                <br><a href="${pageContext.request.contextPath}/alumni"
                                                    class="btn btn-sm btn-success mt-2">Clear
                                                    Filter</a>
                                                <% } %>
                                        </div>
                                        <% } %>
                            </div>
                        </div>
                    </div>

                    <form id="deleteForm" action="${pageContext.request.contextPath}/alumni" method="post"
                        style="display: none;">
                        <input type="hidden" name="action" value="delete">
                        <input type="hidden" name="id" id="deleteId">
                    </form>

                    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
                    <script src="../js/script.js"></script>
                    <script>
                        function confirmDelete(id, name) {
                            if (confirm('Delete alumni: ' + name + '?')) {
                                document.getElementById('deleteId').value = id;
                                document.getElementById('deleteForm').submit();
                            }
                        }
                    </script>
                </body>

                </html>