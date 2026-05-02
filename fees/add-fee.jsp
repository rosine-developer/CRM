<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.*, com.rpcrm.model.Student" %>
<%
    if (session == null || session.getAttribute("userId") == null) { response.sendRedirect("login.jsp"); return; }
    List<Student> students = (List<Student>) request.getAttribute("students");
    if (students == null) students = new ArrayList<>();
    String errorMessage = (String) request.getAttribute("errorMessage");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8"><meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Add Fee - RP Kigali CRM</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.0/font/bootstrap-icons.css">
    <link rel="stylesheet" href="css/styles.css">
</head>
<body>
    <nav class="navbar navbar-expand-lg navbar-dark bg-primary"><div class="container-fluid"><a class="navbar-brand" href="dashboard"><strong>RP Kigali CRM</strong></a></div></nav>
    <div class="container mt-4">
        <div class="row justify-content-center"><div class="col-md-8">
            <div class="card shadow">
                <div class="card-header bg-success text-white"><h4 class="mb-0"><i class="bi bi-plus-circle"></i> Add Fee Record</h4></div>
                <div class="card-body">
                    <% if (errorMessage != null) { %><div class="alert alert-danger"><%= errorMessage %></div><% } %>
                    <form method="post" action="fees">
                        <input type="hidden" name="action" value="add">
                        <div class="mb-3">
                            <label for="studentId" class="form-label">Student *</label>
                            <select class="form-select" id="studentId" name="studentId" required>
                                <option value="">Select Student</option>
                                <% for (Student s : students) { %>
                                    <option value="<%= s.getStudentId() %>"><%= s.getName() %> (<%= s.getProgram() %>)</option>
                                <% } %>
                            </select>
                        </div>
                        <div class="row mb-3">
                            <div class="col-md-4">
                                <label for="feeType" class="form-label">Fee Type *</label>
                                <select class="form-select" id="feeType" name="feeType" required>
                                    <option value="Tuition">Tuition</option>
                                    <option value="Hostel">Hostel</option>
                                    <option value="Library">Library</option>
                                    <option value="Lab">Lab</option>
                                    <option value="Exam">Exam</option>
                                    <option value="Other">Other</option>
                                </select>
                            </div>
                            <div class="col-md-4">
                                <label for="amount" class="form-label">Amount (RWF) *</label>
                                <input type="number" class="form-control" id="amount" name="amount" step="0.01" required>
                            </div>
                            <div class="col-md-4">
                                <label for="dueDate" class="form-label">Due Date *</label>
                                <input type="date" class="form-control" id="dueDate" name="dueDate" required>
                            </div>
                        </div>
                        <div class="row mb-3">
                            <div class="col-md-6">
                                <label for="academicYear" class="form-label">Academic Year *</label>
                                <input type="text" class="form-control" id="academicYear" name="academicYear" placeholder="2025-2026" required>
                            </div>
                            <div class="col-md-6">
                                <label for="semester" class="form-label">Semester *</label>
                                <select class="form-select" id="semester" name="semester" required>
                                    <option value="Semester 1">Semester 1</option>
                                    <option value="Semester 2">Semester 2</option>
                                    <option value="Summer">Summer</option>
                                </select>
                            </div>
                        </div>
                        <div class="mb-3">
                            <label for="remarks" class="form-label">Remarks</label>
                            <input type="text" class="form-control" id="remarks" name="remarks">
                        </div>
                        <div class="d-flex justify-content-between">
                            <a href="fees" class="btn btn-secondary"><i class="bi bi-arrow-left"></i> Back</a>
                            <button type="submit" class="btn btn-success"><i class="bi bi-check-circle"></i> Add Fee</button>
                        </div>
                    </form>
                </div>
            </div>
        </div></div>
    </div>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
