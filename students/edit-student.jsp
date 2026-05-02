<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ page import="com.rpcrm.model.Student" %>
        <% if (session==null || session.getAttribute("userId")==null) { response.sendRedirect("../login.jsp"); return; }
            String username=(String) session.getAttribute("username"); Student student=(Student)
            request.getAttribute("student"); String errorMessage=(String) request.getAttribute("errorMessage"); if
            (student==null) { response.sendRedirect("../students"); return; } String ctx=request.getContextPath(); %>

            <!DOCTYPE html>
            <html lang="en">

            <head>
                <meta charset="UTF-8">
                <title>Edit Student</title>
                <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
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
                            </ul>
                        </div>
                    </div>
                </nav>

                <div class="container mt-4">
                    <h2>Edit Student</h2>
                    <% if (errorMessage !=null) { %>
                        <div class="alert alert-danger">
                            <%= errorMessage %>
                        </div>
                        <% } %>

                            <form action="<%= ctx %>/students" method="post">
                                <input type="hidden" name="action" value="update">
                                <input type="hidden" name="studentId" value="<%= student.getStudentId() %>">

                                <div class="mb-3">
                                    <label>Name</label>
                                    <input type="text" name="name" class="form-control" value="<%= student.getName() %>"
                                        required>
                                </div>
                                <div class="mb-3">
                                    <label>Email</label>
                                    <input type="email" name="email" class="form-control"
                                        value="<%= student.getEmail() %>" required>
                                </div>
                                <div class="mb-3">
                                    <label>Phone</label>
                                    <input type="tel" name="phone" class="form-control"
                                        value="<%= student.getPhone() != null ? student.getPhone() : "" %>">
                                </div>
                                <div class="mb-3">
                                    <label>Program</label>
                                    <select name="program" class="form-control" required>
                                        <option value="Computer Science" <%="Computer Science"
                                            .equals(student.getProgram()) ? "selected" : "" %>>CS</option>
                                        <option value="Business Administration" <%="Business Administration"
                                            .equals(student.getProgram()) ? "selected" : "" %>>Business</option>
                                        <option value="Civil Engineering" <%="Civil Engineering"
                                            .equals(student.getProgram()) ? "selected" : "" %>>Civil Eng</option>
                                        <option value="Electrical Engineering" <%="Electrical Engineering"
                                            .equals(student.getProgram()) ? "selected" : "" %>>Elec Eng</option>
                                        <option value="Nursing" <%="Nursing" .equals(student.getProgram()) ? "selected"
                                            : "" %>>Nursing</option>
                                        <option value="Accounting" <%="Accounting" .equals(student.getProgram())
                                            ? "selected" : "" %>>Accounting</option>
                                        <option value="Information Technology" <%="Information Technology"
                                            .equals(student.getProgram()) ? "selected" : "" %>>IT</option>
                                    </select>
                                </div>
                                <div class="mb-3">
                                    <label>Year</label>
                                    <select name="year" class="form-control" required>
                                        <option value="1" <%=student.getYear()==1 ? "selected" : "" %>>1</option>
                                        <option value="2" <%=student.getYear()==2 ? "selected" : "" %>>2</option>
                                        <option value="3" <%=student.getYear()==3 ? "selected" : "" %>>3</option>
                                        <option value="4" <%=student.getYear()==4 ? "selected" : "" %>>4</option>
                                    </select>
                                </div>
                                <div class="mb-3">
                                    <label>Enrollment Date</label>
                                    <input type="date" name="enrollmentDate" class="form-control"
                                        value="<%= student.getEnrollmentDate() %>" required>
                                </div>
                                <div class="mb-3">
                                    <label>Status</label>
                                    <select name="status" class="form-control" required>
                                        <option value="Active" <%="Active" .equals(student.getStatus()) ? "selected"
                                            : "" %>>Active</option>
                                        <option value="Inactive" <%="Inactive" .equals(student.getStatus()) ? "selected"
                                            : "" %>>Inactive</option>
                                        <option value="Graduated" <%="Graduated" .equals(student.getStatus())
                                            ? "selected" : "" %>>Graduated</option>
                                        <option value="Suspended" <%="Suspended" .equals(student.getStatus())
                                            ? "selected" : "" %>>Suspended</option>
                                    </select>
                                </div>

                                <button type="submit" class="btn btn-warning">Update</button>
                                <a href="<%= ctx %>/students" class="btn btn-secondary">Cancel</a>
                            </form>
                </div>
            </body>

            </html>