<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ page import="java.util.*, com.rpcrm.model.Applicant" %>
        <% if (session==null || session.getAttribute("userId")==null) { response.sendRedirect("../login.jsp"); return; }
            String username=(String) session.getAttribute("username"); String userRole=(String)
            session.getAttribute("userRole"); List<Applicant> applicants = (List<Applicant>)
                request.getAttribute("applicants");
                String statusFilter = (String) request.getAttribute("statusFilter");
                %>
                <!DOCTYPE html>
                <html lang="en">

                <head>
                    <meta charset="UTF-8">
                    <meta name="viewport" content="width=device-width, initial-scale=1.0">
                    <title>Applicants - RP Kigali CRM</title>
                    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css"
                        rel="stylesheet">
                    <link rel="stylesheet"
                        href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.0/font/bootstrap-icons.css">
                </head>

                <body>
                    <nav class="navbar navbar-expand-lg navbar-dark bg-primary">
                        <div class="container-fluid">
                            <a class="navbar-brand" href="../dashboard"><strong>RP Kigali CRM</strong></a>
                            <div class="collapse navbar-collapse">
                                <ul class="navbar-nav me-auto">
                                    <li class="nav-item"><a class="nav-link" href="../dashboard"><i
                                                class="bi bi-speedometer2"></i> Dashboard</a></li>
                                    <% if ("Admin".equals(userRole) || "Staff" .equals(userRole)) { %>
                                        <li class="nav-item"><a class="nav-link" href="../students"><i
                                                    class="bi bi-people"></i> Students</a></li>
                                        <% } %>
                                            <li class="nav-item"><a class="nav-link active" href="../applicants"><i
                                                        class="bi bi-file-earmark-person"></i> Applicants</a></li>
                                            <% if ("Admin".equals(userRole) || "Manager" .equals(userRole)) { %>
                                                <li class="nav-item"><a class="nav-link" href="../alumni"><i
                                                            class="bi bi-mortarboard"></i> Alumni</a></li>
                                                <% } %>
                                </ul>
                                <ul class="navbar-nav">
                                    <li class="nav-item dropdown">
                                        <a class="nav-link dropdown-toggle" href="#" role="button"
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

                    <div class="container mt-4">
                        <h2><i class="bi bi-file-earmark-person"></i> Applicant Management</h2>
                        <hr>

                        <div class="row mb-3">
                            <div class="col-md-6">
                                <a href="../applicants?action=add" class="btn btn-primary"><i
                                        class="bi bi-plus-circle"></i> Add Applicant</a>
                            </div>
                            <div class="col-md-6">
                                <form action="../applicants" method="get" class="d-flex">
                                    <select class="form-select me-2" name="status" onchange="this.form.submit()">
                                        <option value="">All Statuses</option>
                                        <option value="Pending" <%="Pending" .equals(statusFilter) ? "selected" : "" %>
                                            >Pending</option>
                                        <option value="Approved" <%="Approved" .equals(statusFilter) ? "selected" : ""
                                            %>>Approved</option>
                                        <option value="Rejected" <%="Rejected" .equals(statusFilter) ? "selected" : ""
                                            %>>Rejected</option>
                                    </select>
                                </form>
                            </div>
                        </div>

                        <div class="card shadow-sm">
                            <div class="card-body">
                                <% if (applicants !=null && !applicants.isEmpty()) { %>
                                    <div class="mb-3">
                                        <input type="text" id="tableSearch" onkeyup="searchTable('tableSearch', 'dataTable')" class="form-control" placeholder="Live search/filter this table...">
                                    </div>
                                    <div class="table-responsive">
                                        <table class="table table-hover" id="dataTable">
                                            <thead class="table-warning">
                                                <tr>
                                                    <th>ID</th>
                                                    <th>Name</th>
                                                    <th>Email</th>
                                                    <th>Phone</th>
                                                    <th>Program</th>
                                                    <th>Application Date</th>
                                                    <th>Status</th>
                                                    <th>Actions</th>
                                                </tr>
                                            </thead>
                                            <tbody>
                                                <% for (Applicant applicant : applicants) { %>
                                                    <tr>
                                                        <td>
                                                            <%= applicant.getApplicantId() %>
                                                        </td>
                                                        <td>
                                                            <%= applicant.getName() %>
                                                        </td>
                                                        <td>
                                                            <%= applicant.getEmail() %>
                                                        </td>
                                                        <td>
                                                            <%= applicant.getPhone() !=null ? applicant.getPhone()
                                                                : "N/A" %>
                                                        </td>
                                                        <td>
                                                            <%= applicant.getProgram() %>
                                                        </td>
                                                        <td>
                                                            <%= applicant.getApplicationDate() %>
                                                        </td>
                                                        <td>
                                                            <% if ("Pending".equals(applicant.getStatus())) { %>
                                                                <span class="badge bg-warning text-dark">Pending</span>
                                                                <% } else if ("Approved".equals(applicant.getStatus()))
                                                                    { %>
                                                                    <span class="badge bg-success">Approved</span>
                                                                    <% } else if
                                                                        ("Rejected".equals(applicant.getStatus())) { %>
                                                                        <span class="badge bg-danger">Rejected</span>
                                                                        <% } %>
                                                        </td>
                                                        <td>
                                                            <% if ("Pending".equals(applicant.getStatus()) &&
                                                                ("Admin".equals(userRole) || "Manager".equals(userRole) || "Admission Officer"
                                                                .equals(userRole))) { %>
                                                                <form action="../applicants" method="post"
                                                                    style="display:inline;">
                                                                    <input type="hidden" name="action" value="approve">
                                                                    <input type="hidden" name="id"
                                                                        value="<%= applicant.getApplicantId() %>">
                                                                    <button type="submit" class="btn btn-sm btn-success"
                                                                        title="Approve">
                                                                        <i class="bi bi-check-circle"></i>
                                                                    </button>
                                                                </form>
                                                                <form action="../applicants" method="post"
                                                                    style="display:inline;">
                                                                    <input type="hidden" name="action" value="reject">
                                                                    <input type="hidden" name="id"
                                                                        value="<%= applicant.getApplicantId() %>">
                                                                    <button type="submit" class="btn btn-sm btn-danger"
                                                                        title="Reject">
                                                                        <i class="bi bi-x-circle"></i>
                                                                    </button>
                                                                </form>
                                                                <% } %>
                                                                    <% if ("Admin".equals(userRole) || "Manager".equals(userRole)) { %>
                                                                        <a href="../applicants?action=edit&id=<%= applicant.getApplicantId() %>"
                                                                            class="btn btn-sm btn-warning" title="Edit">
                                                                            <i class="bi bi-pencil"></i>
                                                                        </a>
                                                                        <button
                                                                            onclick="confirmDelete(<%= applicant.getApplicantId() %>, '<%= applicant.getName() %>')"
                                                                            class="btn btn-sm btn-secondary"
                                                                            title="Delete">
                                                                            <i class="bi bi-trash"></i>
                                                                        </button>
                                                                        <% } %>
                                                        </td>
                                                    </tr>
                                                    <% } %>
                                            </tbody>
                                        </table>
                                    </div>
                                    <% } else { %>
                                        <div class="alert alert-info text-center">
                                            <i class="bi bi-info-circle"></i> No applicants found.
                                        </div>
                                        <% } %>
                            </div>
                        </div>
                    </div>

                    <form id="deleteForm" action="../applicants" method="post" style="display: none;">
                        <input type="hidden" name="action" value="delete">
                        <input type="hidden" name="id" id="deleteId">
                    </form>

                    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
                    <script src="../js/script.js"></script>
                    <script>
                        function confirmDelete(id, name) {
                            if (confirm('Delete applicant: ' + name + '?')) {
                                document.getElementById('deleteId').value = id;
                                document.getElementById('deleteForm').submit();
                            }
                        }
                    </script>
                </body>

                </html>