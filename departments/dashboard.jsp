<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ page import="java.util.*" %>
        <%@ page import="com.rpcrm.model.Department" %>
            <% if (session==null || session.getAttribute("userId")==null) {
                response.sendRedirect(request.getContextPath() + "/login.jsp" ); return; } String username=(String)
                session.getAttribute("username"); String userRole=(String) session.getAttribute("userRole");
                @SuppressWarnings("unchecked") List<Department> departments = (List<Department>)
                    request.getAttribute("departments");

                    @SuppressWarnings("unchecked")
                    Map<Integer, Integer> studentCounts = (Map<Integer, Integer>) request.getAttribute("studentCounts");
                            %>
                            <!DOCTYPE html>
                            <html lang="en">

                            <head>
                                <meta charset="UTF-8">
                                <meta name="viewport" content="width=device-width, initial-scale=1.0">
                                <title>Departments - RP Kigali CRM</title>
                                <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css"
                                    rel="stylesheet">
                                <link rel="stylesheet"
                                    href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.0/font/bootstrap-icons.css">
                                <link rel="stylesheet" href="${pageContext.request.contextPath}/css/styles.css">
                                <style>
                                    .department-card {
                                        transition: all 0.3s ease;
                                        border: none;
                                        box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
                                        height: 100%;
                                    }

                                    .department-card:hover {
                                        transform: translateY(-5px);
                                        box-shadow: 0 8px 15px rgba(0, 0, 0, 0.2);
                                    }

                                    .department-icon {
                                        font-size: 3rem;
                                        margin-bottom: 15px;
                                    }

                                    .card-gradient-cs {
                                        background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
                                    }

                                    .card-gradient-ba {
                                        background: linear-gradient(135deg, #764ba2 0%, #f093fb 100%);
                                    }

                                    .card-gradient-ce {
                                        background: linear-gradient(135deg, #f093fb 0%, #f5576c 100%);
                                    }

                                    .card-gradient-nur {
                                        background: linear-gradient(135deg, #4facfe 0%, #00f2fe 100%);
                                    }

                                    .card-gradient-ee {
                                        background: linear-gradient(135deg, #43e97b 0%, #38f9d7 100%);
                                    }

                                    /* Fallback for other departments */
                                    .card-gradient-default {
                                        background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
                                    }

                                    .stats-badge {
                                        background: rgba(255, 255, 255, 0.2);
                                        backdrop-filter: blur(10px);
                                        border-radius: 20px;
                                        padding: 5px 15px;
                                    }
                                </style>
                            </head>

                            <body>
                                <!-- Navigation Bar -->
                                <nav class="navbar navbar-expand-lg navbar-dark bg-primary">
                                    <div class="container-fluid">
                                        <a class="navbar-brand" href="${pageContext.request.contextPath}/dashboard">
                                            <strong>RP Kigali CRM</strong>
                                        </a>
                                        <button class="navbar-toggler" type="button" data-bs-toggle="collapse"
                                            data-bs-target="#navbarNav">
                                            <span class="navbar-toggler-icon"></span>
                                        </button>
                                        <div class="collapse navbar-collapse" id="navbarNav">
                                            <ul class="navbar-nav me-auto">
                                                <li class="nav-item">
                                                    <a class="nav-link"
                                                        href="${pageContext.request.contextPath}/dashboard">
                                                        <i class="bi bi-speedometer2"></i> Dashboard
                                                    </a>
                                                </li>
                                                <li class="nav-item">
                                                    <a class="nav-link active"
                                                        href="${pageContext.request.contextPath}/departments">
                                                        <i class="bi bi-building"></i> Departments
                                                    </a>
                                                </li>
                                            </ul>
                                            <ul class="navbar-nav">
                                                <li class="nav-item dropdown">
                                                    <a class="nav-link dropdown-toggle" href="#" id="userDropdown"
                                                        role="button" data-bs-toggle="dropdown">
                                                        <i class="bi bi-person-circle"></i>
                                                        <%= username %> (<%= userRole %>)
                                                    </a>
                                                    <ul class="dropdown-menu dropdown-menu-end">
                                                        <li><a class="dropdown-item"
                                                                href="${pageContext.request.contextPath}/logout">
                                                                <i class="bi bi-box-arrow-right"></i> Logout
                                                            </a></li>
                                                    </ul>
                                                </li>
                                            </ul>
                                        </div>
                                    </div>
                                </nav>

                                <!-- Main Content -->
                                <div class="container mt-5">
                                    <div class="row mb-4">
                                        <div class="col-md-8">
                                            <h2><i class="bi bi-building"></i> Department Dashboard</h2>
                                            <p class="text-muted">Select a department to access student information</p>
                                        </div>
                                        <div class="col-md-4 text-end">
                                            <button type="button" class="btn btn-primary" data-bs-toggle="modal"
                                                data-bs-target="#addDeptModal">
                                                <i class="bi bi-plus-circle"></i> Add Department
                                            </button>
                                        </div>
                                        <div class="col-12">
                                            <hr>
                                        </div>
                                    </div>

                                    <% if (departments==null || departments.isEmpty()) { %>
                                        <div class="alert alert-info">
                                            <i class="bi bi-info-circle"></i> No departments available at the moment.
                                        </div>
                                        <% } else { %>
                                            <div class="row g-4">
                                                <% int index=0; String[] gradients={"cs", "ba" , "ce" , "nur" , "ee" };
                                                    for (Department dept : departments) { String
                                                    gradient=gradients[index % gradients.length]; int
                                                    studentCount=(studentCounts !=null) ?
                                                    studentCounts.getOrDefault(dept.getDepartmentId(), 0) : 0; index++;
                                                    %>
                                                    <div class="col-md-6 col-lg-4">
                                                        <div class="card department-card">
                                                            <div
                                                                class="card-header card-gradient-<%= gradient %> text-white text-center py-4">
                                                                <div class="department-icon">
                                                                    <i class="bi bi-mortarboard-fill"></i>
                                                                </div>
                                                                <h4>
                                                                    <%= dept.getDepartmentName() %>
                                                                </h4>
                                                                <div class="stats-badge d-inline-block mt-2">
                                                                    <i class="bi bi-people-fill"></i>
                                                                    <%= studentCount %> Students
                                                                </div>
                                                            </div>
                                                            <div class="card-body">
                                                                <p class="text-muted mb-2">
                                                                    <strong>Code:</strong>
                                                                    <%= dept.getDepartmentCode() %>
                                                                </p>
                                                                <p class="text-muted" style="min-height: 50px;">
                                                                    <%= dept.getDescription() !=null ?
                                                                        dept.getDescription()
                                                                        : "No description available" %>
                                                                </p>
                                                                <a href="department-auth?deptId=<%= dept.getDepartmentId() %>"
                                                                    class="btn btn-primary w-100 mt-2">
                                                                    <i class="bi bi-unlock-fill"></i> Access Department
                                                                </a>
                                                            </div>
                                                        </div>
                                                    </div>
                                                    <% } %>
                                            </div>
                                            <% } %>

                                                <!-- Error Message -->
                                                <% String errorMessage=(String) request.getAttribute("errorMessage"); if
                                                    (errorMessage !=null) { %>
                                                    <div class="alert alert-danger alert-dismissible fade show mt-3"
                                                        role="alert">
                                                        <%= errorMessage %>
                                                            <button type="button" class="btn-close"
                                                                data-bs-dismiss="alert"></button>
                                                    </div>
                                                    <% } %>

                                                        <!-- Add Department Modal -->
                                                        <div class="modal fade" id="addDeptModal" tabindex="-1">
                                                            <div class="modal-dialog">
                                                                <div class="modal-content">
                                                                    <div class="modal-header">
                                                                        <h5 class="modal-title">Add New Department</h5>
                                                                        <button type="button" class="btn-close"
                                                                            data-bs-dismiss="modal"></button>
                                                                    </div>
                                                                    <form action="departments" method="post">
                                                                        <input type="hidden" name="action"
                                                                            value="add_department">
                                                                        <div class="modal-body">
                                                                            <div class="mb-3">
                                                                                <label for="deptName"
                                                                                    class="form-label">Department
                                                                                    Name</label>
                                                                                <input type="text" class="form-control"
                                                                                    id="deptName" name="departmentName"
                                                                                    required>
                                                                            </div>
                                                                            <div class="mb-3">
                                                                                <label for="deptCode"
                                                                                    class="form-label">Department
                                                                                    Code</label>
                                                                                <input type="text" class="form-control"
                                                                                    id="deptCode" name="departmentCode"
                                                                                    required
                                                                                    placeholder="e.g., CS, IT, ME">
                                                                            </div>
                                                                            <div class="mb-3">
                                                                                <label for="passCode"
                                                                                    class="form-label">Pass Code</label>
                                                                                <input type="password"
                                                                                    class="form-control" id="passCode"
                                                                                    name="passCode" required
                                                                                    placeholder="Enter a secure pass code">
                                                                            </div>
                                                                            <div class="mb-3">
                                                                                <label for="deptDesc"
                                                                                    class="form-label">Description</label>
                                                                                <textarea class="form-control"
                                                                                    id="deptDesc" name="description"
                                                                                    rows="3"></textarea>
                                                                            </div>
                                                                        </div>
                                                                        <div class="modal-footer">
                                                                            <button type="button"
                                                                                class="btn btn-secondary"
                                                                                data-bs-dismiss="modal">Cancel</button>
                                                                            <button type="submit"
                                                                                class="btn btn-primary">Create
                                                                                Department</button>
                                                                        </div>
                                                                    </form>
                                                                </div>
                                                            </div>
                                                        </div>
                                </div>
                                <script
                                    src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
                            </body>

                            </html>