<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ page import="java.time.LocalDate" %>
        <% if (session==null || session.getAttribute("userId")==null) { response.sendRedirect(request.getContextPath()
            + "/login.jsp" ); return; } String username=(String) session.getAttribute("username"); String
            errorMessage=(String) request.getAttribute("errorMessage"); int currentYear=LocalDate.now().getYear(); %>
            <!DOCTYPE html>
            <html lang="en">

            <head>
                <meta charset="UTF-8">
                <meta name="viewport" content="width=device-width, initial-scale=1.0">
                <title>Add Alumni - RP Kigali CRM</title>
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
                        <ul class="navbar-nav ms-auto">
                            <li class="nav-item"><span class="nav-link"><i class="bi bi-person-circle"></i>
                                    <%= username %>
                                </span></li>
                        </ul>
                    </div>
                </nav>

                <div class="container mt-4">
                    <div class="row">
                        <div class="col-md-8 offset-md-2">
                            <div class="card shadow-sm">
                                <div class="card-header bg-success text-white">
                                    <h4><i class="bi bi-plus-circle"></i> Add New Alumni</h4>
                                </div>
                                <div class="card-body">
                                    <% if (errorMessage !=null) { %>
                                        <div class="alert alert-danger alert-dismissible fade show">
                                            <%= errorMessage %>
                                                <button type="button" class="btn-close"
                                                    data-bs-dismiss="alert"></button>
                                        </div>
                                        <% } %>

                                            <form action="${pageContext.request.contextPath}/alumni" method="post">
                                                <input type="hidden" name="action" value="add">

                                                <div class="mb-3">
                                                    <label for="name" class="form-label">Full Name <span
                                                            class="text-danger">*</span></label>
                                                    <input type="text" class="form-control" id="name" name="name"
                                                        required>
                                                </div>

                                                <div class="mb-3">
                                                    <label for="email" class="form-label">Email <span
                                                            class="text-danger">*</span></label>
                                                    <input type="email" class="form-control" id="email" name="email"
                                                        required>
                                                </div>

                                                <div class="mb-3">
                                                    <label for="phone" class="form-label">Phone Number</label>
                                                    <input type="tel" class="form-control" id="phone" name="phone"
                                                        placeholder="+250788123456">
                                                </div>

                                                <div class="mb-3">
                                                    <label for="program" class="form-label">Program <span
                                                            class="text-danger">*</span></label>
                                                    <select class="form-select" id="program" name="program" required>
                                                        <option value="">-- Select Program --</option>
                                                        <option value="Computer Science">Computer Science</option>
                                                        <option value="Business Administration">Business Administration
                                                        </option>
                                                        <option value="Civil Engineering">Civil Engineering</option>
                                                        <option value="Electrical Engineering">Electrical Engineering
                                                        </option>
                                                        <option value="Nursing">Nursing</option>
                                                        <option value="Accounting">Accounting</option>
                                                        <option value="Information Technology">Information Technology
                                                        </option>
                                                    </select>
                                                </div>

                                                <div class="mb-3">
                                                    <label for="graduationYear" class="form-label">Graduation Year <span
                                                            class="text-danger">*</span></label>
                                                    <input type="number" class="form-control" id="graduationYear"
                                                        name="graduationYear" min="2000" max="<%= currentYear %>"
                                                        value="<%= currentYear %>" required>
                                                    <div class="form-text">Must be a past year</div>
                                                </div>

                                                <div class="mb-3">
                                                    <label for="jobStatus" class="form-label">Job Status <span
                                                            class="text-danger">*</span></label>
                                                    <select class="form-select" id="jobStatus" name="jobStatus"
                                                        required>
                                                        <option value="Unemployed">Unemployed</option>
                                                        <option value="Employed">Employed</option>
                                                        <option value="Self-Employed">Self-Employed</option>
                                                        <option value="Further Studies">Further Studies</option>
                                                    </select>
                                                </div>

                                                <div class="mb-3">
                                                    <label for="currentEmployer" class="form-label">Current
                                                        Employer</label>
                                                    <input type="text" class="form-control" id="currentEmployer"
                                                        name="currentEmployer" placeholder="Company name (if employed)">
                                                </div>

                                                <div class="d-grid gap-2 d-md-flex justify-content-md-end">
                                                    <a href="${pageContext.request.contextPath}/alumni"
                                                        class="btn btn-secondary">
                                                        <i class="bi bi-x-circle"></i> Cancel
                                                    </a>
                                                    <button type="submit" class="btn btn-success">
                                                        <i class="bi bi-check-circle"></i> Add Alumni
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