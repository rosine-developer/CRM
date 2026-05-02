<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ page import="java.util.*" %>
        <%@ page import="com.rpcrm.model.Department" %>
            <%@ page import="com.rpcrm.model.Student" %>
                <% if (session==null || session.getAttribute("userId")==null) {
                    response.sendRedirect(request.getContextPath() + "/login.jsp" ); return; } Integer
                    currentDeptId=(Integer) session.getAttribute("currentDepartmentId"); if (currentDeptId==null) {
                    response.sendRedirect(request.getContextPath() + "/departments" ); return; } Department
                    department=(Department) request.getAttribute("department"); @SuppressWarnings("unchecked")
                    List<Student> students = (List<Student>) request.getAttribute("students");

                        Integer totalStudents = (Integer) request.getAttribute("totalStudents");

                        String username = (String) session.getAttribute("username");
                        String currentDeptName = (String) session.getAttribute("currentDepartmentName");
                        %>
                        <!DOCTYPE html>
                        <html lang="en">

                        <head>
                            <meta charset="UTF-8">
                            <meta name="viewport" content="width=device-width, initial-scale=1.0">
                            <title>
                                <%= department !=null ? department.getDepartmentName() : "Department" %> Students
                            </title>
                            <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css"
                                rel="stylesheet">
                            <link rel="stylesheet"
                                href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.0/font/bootstrap-icons.css">
                            <link rel="stylesheet" href="${pageContext.request.contextPath}/css/styles.css">
                            <style>
                                .student-card {
                                    transition: all 0.3s ease;
                                    border-left: 4px solid #667eea;
                                }

                                .student-card:hover {
                                    box-shadow: 0 5px 15px rgba(0, 0, 0, 0.1);
                                    transform: translateX(5px);
                                }

                                .year-badge {
                                    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
                                }

                                .status-badge {
                                    font-size: 0.85rem;
                                    padding: 4px 12px;
                                }

                                .dept-header {
                                    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
                                    color: white;
                                    padding: 30px 0;
                                    margin-bottom: 30px;
                                }

                                .search-box {
                                    border-radius: 20px;
                                    border: 2px solid #667eea;
                                }
                            </style>
                        </head>

                        <body>
                            <!-- Department Header -->
                            <div class="dept-header">
                                <div class="container">
                                    <div class="row align-items-center">
                                        <div class="col-md-8">
                                            <h2>
                                                <i class="bi bi-mortarboard-fill"></i>
                                                <%= department !=null ? department.getDepartmentName() : "Department" %>
                                                    Students
                                            </h2>
                                            <p class="mb-0">
                                                Logged in as: <%= username %>
                                            </p>
                                        </div>
                                        <div class="col-md-4 text-end">
                                            <button type="button" class="btn btn-outline-light me-2"
                                                data-bs-toggle="modal" data-bs-target="#addStudentModal">
                                                <i class="bi bi-person-plus"></i> Add Student
                                            </button>
                                            <a href="${pageContext.request.contextPath}/departments"
                                                class="btn btn-light me-2">
                                                <i class="bi bi-arrow-left"></i> Back to Departments
                                            </a>
                                            <a href="${pageContext.request.contextPath}/logout"
                                                class="btn btn-outline-light">
                                                <i class="bi bi-box-arrow-right"></i> Logout
                                            </a>
                                        </div>
                                    </div>
                                </div>
                            </div>

                            <!-- Main Content -->
                            <div class="container">
                                <!-- Statistics -->
                                <div class="row mb-4">
                                    <div class="col-md-12">
                                        <div class="card border-0 shadow-sm">
                                            <div class="card-body">
                                                <div class="row text-center">
                                                    <div class="col-md-3">
                                                        <h3 class="text-primary">
                                                            <%= totalStudents !=null ? totalStudents : 0 %>
                                                        </h3>
                                                        <p class="text-muted mb-0">Total Students</p>
                                                    </div>
                                                    <div class="col-md-3">
                                                        <h3 class="text-success">
                                                            <%= students !=null ? students.stream().filter(s ->
                                                                "Active".equals(s.getStatus())).count() : 0 %>
                                                        </h3>
                                                        <p class="text-muted mb-0">Active</p>
                                                    </div>
                                                    <div class="col-md-3">
                                                        <h3 class="text-info">
                                                            <%= department !=null ? department.getDepartmentCode() : ""
                                                                %>
                                                        </h3>
                                                        <p class="text-muted mb-0">Department Code</p>
                                                    </div>
                                                    <div class="col-md-3">
                                                        <h3 class="text-warning">
                                                            <%= students !=null ?
                                                                students.stream().map(Student::getYear).distinct().count()
                                                                : 0 %>
                                                        </h3>
                                                        <p class="text-muted mb-0">Year Levels</p>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>

                                <!-- Search Bar -->
                                <div class="row mb-4">
                                    <div class="col-12">
                                        <input type="text" id="searchInput" class="form-control search-box"
                                            placeholder="ðŸ”  Search students by name, email, or year...">
                                    </div>
                                </div>

                                <!-- Students List -->
                                <% if (students==null || students.isEmpty()) { %>
                                    <div class="alert alert-info">
                                        <i class="bi bi-info-circle"></i> No students found in this department.
                                    </div>
                                    <% } else { %>
                                        <div class="row g-3" id="studentsList">
                                            <% for (Student student : students) { %>
                                                <div class="col-12 student-item"
                                                    data-search="<%= student.getName().toLowerCase() + " " + student.getEmail().toLowerCase() + " " + student.getYear() %>">
                                                    <div class="card student-card">
                                                        <div class="card-body">
                                                            <div class="row align-items-center">
                                                                <div class="col-md-1 text-center">
                                                                    <div class="bg-primary text-white rounded-circle d-inline-flex align-items-center justify-content-center"
                                                                        style="width: 50px; height: 50px; font-size: 1.5rem;">
                                                                        <%= student.getName().substring(0,
                                                                            1).toUpperCase() %>
                                                                    </div>
                                                                </div>
                                                                <div class="col-md-3">
                                                                    <h5 class="mb-1">
                                                                        <%= student.getName() %>
                                                                    </h5>
                                                                    <small class="text-muted"><i
                                                                            class="bi bi-envelope"></i>
                                                                        <%= student.getEmail() %>
                                                                    </small>
                                                                </div>
                                                                <div class="col-md-2">
                                                                    <small class="text-muted d-block">Program</small>
                                                                    <span>
                                                                        <%= student.getProgram() %>
                                                                    </span>
                                                                </div>
                                                                <div class="col-md-1 text-center">
                                                                    <span class="badge year-badge text-white">Year <%=
                                                                            student.getYear() %></span>
                                                                </div>
                                                                <div class="col-md-2 text-center">
                                                                    <% String statusClass="secondary" ; if
                                                                        ("Active".equals(student.getStatus()))
                                                                        statusClass="success" ; else if
                                                                        ("Graduated".equals(student.getStatus()))
                                                                        statusClass="info" ; else if
                                                                        ("Suspended".equals(student.getStatus()))
                                                                        statusClass="warning" ; else if
                                                                        ("Rejected".equals(student.getStatus()))
                                                                        statusClass="danger" ; %>
                                                                        <span
                                                                            class="badge bg-<%= statusClass %> status-badge">
                                                                            <%= student.getStatus() %>
                                                                        </span>
                                                                </div>
                                                                <div class="col-md-3 text-end">
                                                                    <div class="btn-group" role="group">
                                                                        <% if ("Active".equals(student.getStatus())) { %>
                                                                            <a href="${pageContext.request.contextPath}/attendance?action=add&studentId=<%= student.getStudentId() %>"
                                                                               class="btn btn-outline-primary btn-sm me-1" title="Record Attendance">
                                                                                <i class="bi bi-calendar-check"></i> Attendance
                                                                            </a>
                                                                        <% } %>
                                                                        <% if (!"Active".equals(student.getStatus())) {
                                                                            %>
                                                                            <form action="department-students"
                                                                                method="post" class="d-inline">
                                                                                <input type="hidden" name="action"
                                                                                    value="enroll">
                                                                                <input type="hidden" name="deptId"
                                                                                    value="<%= department.getDepartmentId() %>">
                                                                                <input type="hidden" name="studentId"
                                                                                    value="<%= student.getStudentId() %>">
                                                                                <button type="submit"
                                                                                    class="btn btn-outline-success btn-sm"
                                                                                    title="Enroll Student">
                                                                                    <i class="bi bi-check-circle"></i>
                                                                                    Enroll
                                                                                </button>
                                                                            </form>
                                                                            <% } %>

                                                                                <% if
                                                                                    (!"Rejected".equals(student.getStatus()))
                                                                                    { %>
                                                                                    <form action="department-students"
                                                                                        method="post"
                                                                                        class="d-inline ms-1">
                                                                                        <input type="hidden"
                                                                                            name="action"
                                                                                            value="reject">
                                                                                        <input type="hidden"
                                                                                            name="deptId"
                                                                                            value="<%= department.getDepartmentId() %>">
                                                                                        <input type="hidden"
                                                                                            name="studentId"
                                                                                            value="<%= student.getStudentId() %>">
                                                                                        <button type="submit"
                                                                                            class="btn btn-outline-danger btn-sm"
                                                                                            title="Reject Student">
                                                                                            <i
                                                                                                class="bi bi-x-circle"></i>
                                                                                            Reject
                                                                                        </button>
                                                                                    </form>
                                                                                    <% } %>
                                                                    </div>
                                                                </div>
                                                            </div>
                                                        </div>
                                                    </div>
                                                </div>
                                                <% } %>
                                        </div>
                                        <% } %>
                            </div>

                            <!-- Add Student Modal -->
                            <div class="modal fade" id="addStudentModal" tabindex="-1">
                                <div class="modal-dialog">
                                    <div class="modal-content">
                                        <div class="modal-header">
                                            <h5 class="modal-title">Add New Student</h5>
                                            <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                                        </div>
                                        <form action="department-students" method="post">
                                            <input type="hidden" name="action" value="add_student">
                                            <input type="hidden" name="deptId"
                                                value="<%= department.getDepartmentId() %>">

                                            <div class="modal-body">
                                                <div class="mb-3">
                                                    <label for="studentName" class="form-label">Full Name</label>
                                                    <input type="text" class="form-control" id="studentName" name="name"
                                                        required>
                                                </div>
                                                <div class="mb-3">
                                                    <label for="studentEmail" class="form-label">Email Address</label>
                                                    <input type="email" class="form-control" id="studentEmail"
                                                        name="email" required>
                                                </div>
                                                <div class="mb-3">
                                                    <label for="studentPhone" class="form-label">Phone Number</label>
                                                    <input type="tel" class="form-control" id="studentPhone"
                                                        name="phone">
                                                </div>
                                                <div class="mb-3">
                                                    <label for="studentProgram" class="form-label">Program</label>
                                                    <input type="text" class="form-control" id="studentProgram"
                                                        name="program" required
                                                        placeholder="e.g., BSc Computer Science">
                                                </div>
                                                <div class="mb-3">
                                                    <label for="studentYear" class="form-label">Year Level</label>
                                                    <select class="form-select" id="studentYear" name="year" required>
                                                        <option value="1">Year 1</option>
                                                        <option value="2">Year 2</option>
                                                        <option value="3">Year 3</option>
                                                        <option value="4">Year 4</option>
                                                    </select>
                                                </div>
                                            </div>
                                            <div class="modal-footer">
                                                <button type="button" class="btn btn-secondary"
                                                    data-bs-dismiss="modal">Cancel</button>
                                                <button type="submit" class="btn btn-primary">Add Student</button>
                                            </div>
                                        </form>
                                    </div>
                                </div>
                            </div>

                            <script
                                src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
                            <script>
                                // Search functionality
                                document.getElementById('searchInput').addEventListener('keyup', function (e) {
                                    const searchTerm = e.target.value.toLowerCase();
                                    const students = document.querySelectorAll('.student-item');

                                    students.forEach(function (student) {
                                        const searchData = student.getAttribute('data-search');
                                        if (searchData.includes(searchTerm)) {
                                            student.style.display = '';
                                        } else {
                                            student.style.display = 'none';
                                        }
                                    });
                                });
                            </script>
                        </body>

                        </html>