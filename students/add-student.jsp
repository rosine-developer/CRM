<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ page import="java.time.LocalDate" %>
        <% if (session==null || session.getAttribute("userId")==null) { response.sendRedirect("../login.jsp"); return; }
            String username=(String) session.getAttribute("username"); String errorMessage=(String)
            request.getAttribute("errorMessage"); String today=LocalDate.now().toString(); String
            ctx=request.getContextPath(); %>

            <!DOCTYPE html>
            <html lang="en">

            <head>
                <meta charset="UTF-8">
                <title>Add Student</title>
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
                    <h2>Add Student</h2>
                    <% if (errorMessage !=null) { %>
                        <div class="alert alert-danger">
                            <%= errorMessage %>
                        </div>
                        <% } %>

                            <form action="<%= ctx %>/students" method="post">
                                <input type="hidden" name="action" value="add">
                                <div class="mb-3">
                                    <label>Name</label>
                                    <input type="text" name="name" class="form-control" required>
                                </div>
                                <div class="mb-3">
                                    <label>Email</label>
                                    <input type="email" name="email" class="form-control" required>
                                </div>
                                <div class="mb-3">
                                    <label>Phone</label>
                                    <input type="tel" name="phone" class="form-control">
                                </div>
                                <div class="mb-3">
                                    <label>Program</label>
                                    <select name="program" class="form-control" required>
                                        <option value="Computer Science">Computer Science</option>
                                        <option value="Information Technology">Information Technology</option>
                                        <option value="Civil Engineering">Civil Engineering</option>
                                        <option value="Electrical Engineering">Electrical Engineering</option>
                                    </select>
                                </div>
                                <div class="mb-3">
                                    <label>Year</label>
                                    <select name="year" class="form-control" required>
                                        <option value="1">1</option>
                                        <option value="2">2</option>
                                        <option value="3">3</option>
                                        <option value="4">4</option>
                                    </select>
                                </div>
                                <div class="mb-3">
                                    <label>Date</label>
                                    <input type="date" name="enrollmentDate" value="<%= today %>" class="form-control"
                                        required>
                                </div>
                                <button type="submit" class="btn btn-primary">Add</button>
                                <a href="<%= ctx %>/students" class="btn btn-secondary">Cancel</a>
                            </form>
                </div>
            </body>

            </html>