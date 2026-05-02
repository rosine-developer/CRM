<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ page import="com.rpcrm.model.Department" %>
        <% if (session==null || session.getAttribute("userId")==null) { response.sendRedirect(request.getContextPath()
            + "/login.jsp" ); return; } Department department=(Department) request.getAttribute("department"); String
            errorMessage=(String) request.getAttribute("errorMessage"); if (department==null) {
            response.sendRedirect(request.getContextPath() + "/departments" ); return; } %>
            <!DOCTYPE html>
            <html lang="en">

            <head>
                <meta charset="UTF-8">
                <meta name="viewport" content="width=device-width, initial-scale=1.0">
                <title>Department Login - <%= department.getDepartmentName() %>
                </title>
                <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
                <link rel="stylesheet"
                    href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.0/font/bootstrap-icons.css">
                <style>
                    body {
                        background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
                        min-height: 100vh;
                        display: flex;
                        align-items: center;
                        justify-content: center;
                        padding: 20px;
                    }

                    .auth-container {
                        background: white;
                        border-radius: 20px;
                        box-shadow: 0 20px 60px rgba(0, 0, 0, 0.3);
                        max-width: 900px;
                        width: 100%;
                        overflow: hidden;
                    }

                    .dept-banner {
                        background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
                        color: white;
                        padding: 40px;
                        text-align: center;
                    }

                    .dept-icon {
                        font-size: 4rem;
                        margin-bottom: 15px;
                    }

                    .forms-container {
                        padding: 40px;
                    }

                    .nav-pills .nav-link {
                        border-radius: 10px;
                        font-weight: 600;
                    }

                    .nav-pills .nav-link.active {
                        background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
                    }

                    .form-container {
                        margin-top: 30px;
                    }

                    .btn-auth {
                        background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
                        border: none;
                        padding: 12px;
                        font-weight: 600;
                        border-radius: 10px;
                    }

                    .btn-auth:hover {
                        transform: translateY(-2px);
                        box-shadow: 0 5px 15px rgba(102, 126, 234, 0.4);
                    }

                    .back-link {
                        color: white;
                        text-decoration: none;
                        margin-top: 20px;
                        display: inline-block;
                    }

                    .back-link:hover {
                        color: rgba(255, 255, 255, 0.8);
                    }
                </style>
            </head>

            <body>
                <div class="auth-container">
                    <div class="dept-banner">
                        <div class="dept-icon">
                            <i class="bi bi-mortarboard-fill"></i>
                        </div>
                        <h2>
                            <%= department.getDepartmentName() %>
                        </h2>
                        <p class="mb-0">
                            <%= department.getDescription() !=null ? department.getDescription() : "" %>
                        </p>
                        <small>Department Code: <%= department.getDepartmentCode() %></small>
                        <br>
                        <a href="${pageContext.request.contextPath}/departments" class="back-link">
                            <i class="bi bi-arrow-left"></i> Back to Departments
                        </a>
                    </div>

                    <div class="forms-container">
                        <!-- Navigation Tabs -->
                        <ul class="nav nav-pills nav-fill mb-4" id="authTabs" role="tablist">
                            <li class="nav-item" role="presentation">
                                <button class="nav-link active" id="login-tab" data-bs-toggle="tab"
                                    data-bs-target="#login" type="button" role="tab" aria-selected="true">
                                    <i class="bi bi-box-arrow-in-right"></i> Login
                                </button>
                            </li>
                            <li class="nav-item" role="presentation">
                                <button class="nav-link" id="register-tab" data-bs-toggle="tab"
                                    data-bs-target="#register" type="button" role="tab" aria-selected="false">
                                    <i class="bi bi-person-plus"></i> Register
                                </button>
                            </li>
                        </ul>

                        <% if (errorMessage !=null) { %>
                            <div class="alert alert-danger alert-dismissible fade show" role="alert">
                                <i class="bi bi-exclamation-triangle-fill"></i>
                                <%= errorMessage %>
                                    <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                            </div>
                        <% } %>

                        <!-- Tab Content -->
                        <div class="tab-content" id="authTabsContent">
                            <!-- Login Form -->
                            <div class="tab-pane fade show active" id="login" role="tabpanel"
                                aria-labelledby="login-tab">
                                <form action="${pageContext.request.contextPath}/department-auth" method="post" class="form-container">
                                    <input type="hidden" name="action" value="login">
                                    <input type="hidden" name="deptId" value="<%= department.getDepartmentId() %>">

                                    <div class="mb-3">
                                        <label for="username" class="form-label">Username</label>
                                        <div class="input-group">
                                            <span class="input-group-text"><i class="bi bi-person"></i></span>
                                            <input type="text" class="form-control" id="username" name="username" required>
                                        </div>
                                    </div>

                                    <div class="mb-4">
                                        <label for="password" class="form-label">Password</label>
                                        <div class="input-group">
                                            <span class="input-group-text"><i class="bi bi-lock"></i></span>
                                            <input type="password" class="form-control" id="password" name="password" required>
                                        </div>
                                    </div>

                                    <button type="submit" class="btn btn-primary btn-auth w-100">
                                        Login to Department
                                    </button>
                                </form>
                            </div>

                            <!-- Register Form -->
                            <div class="tab-pane fade" id="register" role="tabpanel" aria-labelledby="register-tab">
                                <form action="${pageContext.request.contextPath}/department-auth" method="post" class="form-container">
                                    <input type="hidden" name="action" value="register">
                                    <input type="hidden" name="deptId" value="<%= department.getDepartmentId() %>">

                                    <div class="mb-3">
                                        <label for="fullName" class="form-label">Full Name</label>
                                        <div class="input-group">
                                            <span class="input-group-text"><i class="bi bi-person-badge"></i></span>
                                            <input type="text" class="form-control" id="fullName" name="fullName" required>
                                        </div>
                                    </div>

                                    <div class="mb-3">
                                        <label for="email" class="form-label">Email Address</label>
                                        <div class="input-group">
                                            <span class="input-group-text"><i class="bi bi-envelope"></i></span>
                                            <input type="email" class="form-control" id="email" name="email" required>
                                        </div>
                                    </div>

                                    <div class="mb-3">
                                        <label for="regUsername" class="form-label">Username</label>
                                        <div class="input-group">
                                            <span class="input-group-text"><i class="bi bi-person"></i></span>
                                            <input type="text" class="form-control" id="regUsername" name="username" required>
                                        </div>
                                    </div>

                                    <div class="mb-3">
                                        <label for="regPassword" class="form-label">Password</label>
                                        <div class="input-group">
                                            <span class="input-group-text"><i class="bi bi-lock"></i></span>
                                            <input type="password" class="form-control" id="regPassword" name="password" required>
                                        </div>
                                    </div>

                                    <div class="mb-4">
                                        <label for="confirmPassword" class="form-label">Confirm Password</label>
                                        <div class="input-group">
                                            <span class="input-group-text"><i class="bi bi-lock-fill"></i></span>
                                            <input type="password" class="form-control" id="confirmPassword" name="confirmPassword" required>
                                        </div>
                                    </div>

                                    <button type="submit" class="btn btn-primary btn-auth w-100">
                                        Register Account
                                    </button>
                                </form>
                            </div>
                        </div>
                    </div>
                    </div>
                </div>

                <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
            </body>

            </html>