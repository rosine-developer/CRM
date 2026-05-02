<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="com.rpcrm.model.Alumni" %>
<% 
    // Check if user is logged in
    if (session == null || session.getAttribute("userId") == null) {
        response.sendRedirect("../login.jsp");
        return;
    }
    String username = (String) session.getAttribute("username");
    Alumni alumni = (Alumni) request.getAttribute("alumni");
    String errorMessage = (String) request.getAttribute("errorMessage");
    if (alumni == null) {
        response.sendRedirect("../alumni");
        return;
    }
%>

<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Edit Alumni - RP Kigali CRM</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet"
        href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.0/font/bootstrap-icons.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/styles.css">
</head>

<body>
    <!-- Navigation Bar -->
    <nav class="navbar navbar-expand-lg navbar-dark bg-primary">
        <div class="container-fluid">
            <a class="navbar-brand" href="${pageContext.request.contextPath}/dashboard"><strong>RP Kigali CRM</strong></a>
            <button class="navbar-toggler" type="button" data-bs-toggle="collapse"
                data-bs-target="#navbarNav">
                <span class="navbar-toggler-icon"></span>
            </button>
            <div class="collapse navbar-collapse" id="navbarNav">
                <ul class="navbar-nav me-auto">
                    <li class="nav-item">
                        <a class="nav-link" href="${pageContext.request.contextPath}/dashboard"><i class="bi bi-speedometer2"></i>
                            Dashboard</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link active" href="${pageContext.request.contextPath}/alumni"><i class="bi bi-mortarboard"></i>
                            Alumni</a>
                    </li>
                </ul>
                <ul class="navbar-nav">
                    <li class="nav-item">
                        <span class="nav-link"><i class="bi bi-person-circle"></i>
                            <%= username %>
                        </span>
                    </li>
                </ul>
            </div>
        </div>
    </nav>

    <!-- Main Content -->
    <div class="container mt-4">
        <div class="row">
            <div class="col-md-8 offset-md-2">
                <div class="card shadow-sm">
                    <div class="card-header bg-warning text-dark">
                        <h4><i class="bi bi-pencil"></i> Edit Alumni</h4>
                    </div>
                    <div class="card-body">
                        <% if (errorMessage != null) { %>
                            <div class="alert alert-danger alert-dismissible fade show">
                                <%= errorMessage %>
                                    <button type="button" class="btn-close"
                                        data-bs-dismiss="alert"></button>
                            </div>
                        <% } %>

                                <form action="${pageContext.request.contextPath}/alumni" method="post">
                                    <input type="hidden" name="action" value="update">
                                    <input type="hidden" name="alumniId"
                                        value="<%= alumni.getAlumniId() %>">

                                    <div class="mb-3">
                                        <label for="name" class="form-label">Full Name <span
                                                class="text-danger">*</span></label>
                                        <input type="text" class="form-control" id="name" name="name"
                                            value="<%= alumni.getName() %>" required>
                                    </div>

                                    <div class="mb-3">
                                        <label for="email" class="form-label">Email <span
                                                class="text-danger">*</span></label>
                                        <input type="email" class="form-control" id="email" name="email"
                                            value="<%= alumni.getEmail() %>" required>
                                    </div>

                                    <div class="mb-3">
                                        <label for="phone" class="form-label">Phone Number</label>
                                        <input type="tel" class="form-control" id="phone" name="phone"
                                            value="<%= alumni.getPhone() != null ? alumni.getPhone() : "" %>">
                                    </div>

                                    <div class="mb-3">
                                        <label for="program" class="form-label">Program <span
                                                class="text-danger">*</span></label>
                                        <select class="form-select" id="program" name="program" required>
                                            <option value="Computer Science" <%="Computer Science"
                                                .equals(alumni.getProgram()) ? "selected" : "" %>>Computer
                                                Science</option>
                                            <option value="Business Administration"
                                                <%="Business Administration" .equals(alumni.getProgram())
                                                ? "selected" : "" %>>Business Administration</option>
                                            <option value="Civil Engineering" <%="Civil Engineering"
                                                .equals(alumni.getProgram()) ? "selected" : "" %>>Civil
                                                Engineering</option>
                                            <option value="Electrical Engineering"
                                                <%="Electrical Engineering" .equals(alumni.getProgram())
                                                ? "selected" : "" %>>Electrical Engineering</option>
                                            <option value="Nursing" <%="Nursing"
                                                .equals(alumni.getProgram()) ? "selected" : "" %>>Nursing
                                            </option>
                                            <option value="Accounting" <%="Accounting"
                                                .equals(alumni.getProgram()) ? "selected" : "" %>
                                                >Accounting</option>
                                            <option value="Information Technology"
                                                <%="Information Technology" .equals(alumni.getProgram())
                                                ? "selected" : "" %>>Information Technology</option>
                                        </select>
                                    </div>

                                    <div class="mb-3">
                                        <label for="graduationYear" class="form-label">Graduation Year <span class="text-danger">*</span></label>
                                        <input type="number" class="form-control" id="graduationYear" name="graduationYear" 
                                               value="<%= alumni.getGraduationYear() %>" min="2000" max="2030" required>
                                    </div>

                                    <div class="mb-3">
                                        <label for="jobStatus" class="form-label">Job Status <span
                                                class="text-danger">*</span></label>
                                        <select class="form-select" id="jobStatus" name="jobStatus" required>
                                            <option value="Unemployed" <%="Unemployed".equals(alumni.getJobStatus()) ? "selected" : "" %>>Unemployed</option>
                                            <option value="Employed" <%="Employed".equals(alumni.getJobStatus()) ? "selected" : "" %>>Employed</option>
                                            <option value="Self-Employed" <%="Self-Employed".equals(alumni.getJobStatus()) ? "selected" : "" %>>Self-Employed</option>
                                            <option value="Further Studies" <%="Further Studies".equals(alumni.getJobStatus()) ? "selected" : "" %>>Further Studies</option>
                                        </select>
                                    </div>

                                    <div class="mb-3">
                                        <label for="currentEmployer" class="form-label">Current Employer</label>
                                        <input type="text" class="form-control" id="currentEmployer" name="currentEmployer" 
                                               value="<%= alumni.getCurrentEmployer() != null ? alumni.getCurrentEmployer() : "" %>" 
                                               placeholder="If employed">
                                    </div>

                                    <div class="d-grid gap-2 d-md-flex justify-content-md-end">
                                        <a href="${pageContext.request.contextPath}/alumni" class="btn btn-secondary">
                                            <i class="bi bi-x-circle"></i> Cancel
                                        </a>
                                        <button type="submit" class="btn btn-warning">
                                            <i class="bi bi-check-circle"></i> Update Alumni
                                        </button>
                                    </div>
                                </form>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>

</html>
