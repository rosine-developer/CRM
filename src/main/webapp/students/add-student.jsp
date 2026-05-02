<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ page import="java.time.LocalDate" %>
        <% // Check if user is logged in if (session==null || session.getAttribute("userId")==null) {
            response.sendRedirect("../login.jsp"); return; } String username=(String) session.getAttribute("username");
            String errorMessage=(String) request.getAttribute("errorMessage"); LocalDate today=LocalDate.now(); %>

            <!DOCTYPE html>
            <html lang="en">

            <head>
                <meta charset="UTF-8">
                <meta name="viewport" content="width=device-width, initial-scale=1.0">
                <title>Add Student - RP Kigali CRM</title>
                <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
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
                                <div class="card-header bg-primary text-white">
                                    <h4><i class="bi bi-plus-circle"></i> Add New Student</h4>
                                </div>
                                <div class="card-body">
                                    <% if (errorMessage !=null) { %>
                                        <div class="alert alert-danger alert-dismissible fade show">
                                            <%= errorMessage %>
                                                <button type="button" class="btn-close"
                                                    data-bs-dismiss="alert"></button>
                                        </div>
                                        <% } %>

                                            <form action="../students" method="post" onsubmit="return validateForm()">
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
                                                        placeholder="student@rpkigali.ac.rw" required>
                                                    <div class="form-text">Must be a valid email address</div>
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
                                                    <label for="year" class="form-label">Year <span
                                                            class="text-danger">*</span></label>
                                                    <select class="form-select" id="year" name="year" required>
                                                        <option value="">-- Select Year --</option>
                                                        <option value="1">Year 1</option>
                                                        <option value="2">Year 2</option>
                                                        <option value="3">Year 3</option>
                                                        <option value="4">Year 4</option>
                                                    </select>
                                                </div>

                                                <div class="mb-3">
                                                    <label for="enrollmentDate" class="form-label">Enrollment Date <span
                                                            class="text-danger">*</span></label>
                                                    <input type="date" class="form-control" id="enrollmentDate"
                                                        name="enrollmentDate" value="<%= today %>" required>
                                                </div>

                                                <div class="d-grid gap-2 d-md-flex justify-content-md-end">
                                                    <a href="../students" class="btn btn-secondary">
                                                        <i class="bi bi-x-circle"></i> Cancel
                                                    </a>
                                                    <button type="submit" class="btn btn-primary">
                                                        <i class="bi bi-check-circle"></i> Add Student
                                                    </button>
                                                </div>
                                            </form>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>

                <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
                <script>
                    function validateForm() {
                        const email = document.getElementById('email').value;
                        const emailPattern = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;

                        if (!emailPattern.test(email)) {
                            alert('Please enter a valid email address');
                            return false;
                        }

                        return true;
                    }
                </script>
            </body>

            </html>