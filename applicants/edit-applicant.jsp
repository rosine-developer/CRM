<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ page import="com.rpcrm.model.Applicant" %>
        <% if (session==null || session.getAttribute("userId")==null) { response.sendRedirect(request.getContextPath()
            + "/login.jsp" ); return; } String username=(String) session.getAttribute("username"); Applicant
            applicant=(Applicant) request.getAttribute("applicant"); String errorMessage=(String)
            request.getAttribute("errorMessage"); if (applicant==null) { response.sendRedirect(request.getContextPath()
            + "/applicants" ); return; } %>

            <!DOCTYPE html>
            <html lang="en">

            <head>
                <meta charset="UTF-8">
                <meta name="viewport" content="width=device-width, initial-scale=1.0">
                <title>Edit Applicant - RP Kigali CRM</title>
                <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
                <link rel="stylesheet"
                    href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.0/font/bootstrap-icons.css">
                <link rel="stylesheet" href="${pageContext.request.contextPath}/css/styles.css">
            </head>

            <body>
                <nav class="navbar navbar-expand-lg navbar-dark bg-primary">
                    <div class="container-fluid">
                        <a class="navbar-brand" href="${pageContext.request.contextPath}/dashboard"><strong>RP Kigali
                                CRM</strong></a>
                        <button class="navbar-toggler" type="button" data-bs-toggle="collapse"
                            data-bs-target="#navbarNav">
                            <span class="navbar-toggler-icon"></span>
                        </button>
                        <div class="collapse navbar-collapse" id="navbarNav">
                            <ul class="navbar-nav me-auto">
                                <li class="nav-item">
                                    <a class="nav-link" href="${pageContext.request.contextPath}/dashboard">
                                        <i class="bi bi-speedometer2"></i> Dashboard
                                    </a>
                                </li>
                                <li class="nav-item">
                                    <a class="nav-link active" href="${pageContext.request.contextPath}/applicants">
                                        <i class="bi bi-file-earmark-person"></i> Applicants
                                    </a>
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

                <div class="container mt-4">
                    <div class="row">
                        <div class="col-md-8 offset-md-2">
                            <div class="card shadow-sm">
                                <div class="card-header bg-warning text-dark">
                                    <h4><i class="bi bi-pencil"></i> Edit Applicant</h4>
                                </div>
                                <div class="card-body">
                                    <% if (errorMessage !=null) { %>
                                        <div class="alert alert-danger alert-dismissible fade show">
                                            <%= errorMessage %>
                                                <button type="button" class="btn-close"
                                                    data-bs-dismiss="alert"></button>
                                        </div>
                                        <% } %>

                                            <form action="${pageContext.request.contextPath}/applicants" method="post">
                                                <input type="hidden" name="action" value="update">
                                                <input type="hidden" name="applicantId"
                                                    value="<%= applicant.getApplicantId() %>">

                                                <div class="mb-3">
                                                    <label for="name" class="form-label">Full Name <span
                                                            class="text-danger">*</span></label>
                                                    <input type="text" class="form-control" id="name" name="name"
                                                        value="<%= applicant.getName() %>" required>
                                                </div>

                                                <div class="mb-3">
                                                    <label for="email" class="form-label">Email <span
                                                            class="text-danger">*</span></label>
                                                    <input type="email" class="form-control" id="email" name="email"
                                                        value="<%= applicant.getEmail() %>" required>
                                                </div>

                                                <div class="mb-3">
                                                    <label for="phone" class="form-label">Phone Number</label>
                                                    <input type="tel" class="form-control" id="phone" name="phone"
                                                        value="<%= applicant.getPhone() != null ? applicant.getPhone() : "" %>">
                                                </div>

                                                <div class="mb-3">
                                                    <label for="program" class="form-label">Program <span
                                                            class="text-danger">*</span></label>
                                                    <select class="form-select" id="program" name="program" required>
                                                        <option value="Computer Science" <%="Computer Science"
                                                            .equals(applicant.getProgram()) ? "selected" : "" %>
                                                            >Computer Science</option>
                                                        <option value="Business Administration"
                                                            <%="Business Administration" .equals(applicant.getProgram())
                                                            ? "selected" : "" %>>Business Administration</option>
                                                        <option value="Civil Engineering" <%="Civil Engineering"
                                                            .equals(applicant.getProgram()) ? "selected" : "" %>>Civil
                                                            Engineering</option>
                                                        <option value="Electrical Engineering"
                                                            <%="Electrical Engineering" .equals(applicant.getProgram())
                                                            ? "selected" : "" %>>Electrical Engineering</option>
                                                        <option value="Nursing" <%="Nursing"
                                                            .equals(applicant.getProgram()) ? "selected" : "" %>>Nursing
                                                        </option>
                                                        <option value="Accounting" <%="Accounting"
                                                            .equals(applicant.getProgram()) ? "selected" : "" %>
                                                            >Accounting</option>
                                                        <option value="Information Technology"
                                                            <%="Information Technology" .equals(applicant.getProgram())
                                                            ? "selected" : "" %>>Information Technology</option>
                                                    </select>
                                                </div>

                                                <div class="mb-3">
                                                    <label for="applicationDate" class="form-label">Application Date
                                                        <span class="text-danger">*</span></label>
                                                    <input type="date" class="form-control" id="applicationDate"
                                                        name="applicationDate"
                                                        value="<%= applicant.getApplicationDate() %>" required>
                                                </div>

                                                <div class="mb-3">
                                                    <label for="status" class="form-label">Status <span
                                                            class="text-danger">*</span></label>
                                                    <select class="form-select" id="status" name="status" required>
                                                        <option value="Pending" <%="Pending"
                                                            .equals(applicant.getStatus()) ? "selected" : "" %>>Pending
                                                        </option>
                                                        <option value="Approved" <%="Approved"
                                                            .equals(applicant.getStatus()) ? "selected" : "" %>>Approved
                                                        </option>
                                                        <option value="Rejected" <%="Rejected"
                                                            .equals(applicant.getStatus()) ? "selected" : "" %>>Rejected
                                                        </option>
                                                    </select>
                                                </div>

                                                <div class="d-grid gap-2 d-md-flex justify-content-md-end">
                                                    <a href="${pageContext.request.contextPath}/applicants"
                                                        class="btn btn-secondary">
                                                        <i class="bi bi-x-circle"></i> Cancel
                                                    </a>
                                                    <button type="submit" class="btn btn-warning">
                                                        <i class="bi bi-check-circle"></i> Update Applicant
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