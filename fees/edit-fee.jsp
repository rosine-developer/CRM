<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="com.rpcrm.model.Fee" %>
<%
    if (session == null || session.getAttribute("userId") == null) { response.sendRedirect("login.jsp"); return; }
    Fee fee = (Fee) request.getAttribute("fee");
    if (fee == null) { response.sendRedirect("fees"); return; }
    String errorMessage = (String) request.getAttribute("errorMessage");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8"><meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Edit Fee - RP Kigali CRM</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.0/font/bootstrap-icons.css">
    <link rel="stylesheet" href="css/styles.css">
</head>
<body>
    <nav class="navbar navbar-expand-lg navbar-dark bg-primary"><div class="container-fluid"><a class="navbar-brand" href="dashboard"><strong>RP Kigali CRM</strong></a></div></nav>
    <div class="container mt-4">
        <div class="row justify-content-center"><div class="col-md-8">
            <div class="card shadow">
                <div class="card-header bg-warning text-dark"><h4 class="mb-0"><i class="bi bi-pencil"></i> Edit Fee #<%= fee.getFeeId() %></h4></div>
                <div class="card-body">
                    <% if (errorMessage != null) { %><div class="alert alert-danger"><%= errorMessage %></div><% } %>
                    <div class="alert alert-info"><strong>Student:</strong> <%= fee.getStudentName() %></div>
                    <form method="post" action="fees">
                        <input type="hidden" name="action" value="update">
                        <input type="hidden" name="feeId" value="<%= fee.getFeeId() %>">
                        <div class="row mb-3">
                            <div class="col-md-4">
                                <label class="form-label">Fee Type *</label>
                                <select class="form-select" name="feeType" required>
                                    <option value="Tuition" <%= "Tuition".equals(fee.getFeeType()) ? "selected" : "" %>>Tuition</option>
                                    <option value="Hostel" <%= "Hostel".equals(fee.getFeeType()) ? "selected" : "" %>>Hostel</option>
                                    <option value="Library" <%= "Library".equals(fee.getFeeType()) ? "selected" : "" %>>Library</option>
                                    <option value="Lab" <%= "Lab".equals(fee.getFeeType()) ? "selected" : "" %>>Lab</option>
                                    <option value="Exam" <%= "Exam".equals(fee.getFeeType()) ? "selected" : "" %>>Exam</option>
                                    <option value="Other" <%= "Other".equals(fee.getFeeType()) ? "selected" : "" %>>Other</option>
                                </select>
                            </div>
                            <div class="col-md-4">
                                <label class="form-label">Amount (RWF) *</label>
                                <input type="number" class="form-control" name="amount" value="<%= fee.getAmount() %>" step="0.01" required>
                            </div>
                            <div class="col-md-4">
                                <label class="form-label">Due Date *</label>
                                <input type="date" class="form-control" name="dueDate" value="<%= fee.getDueDate() %>" required>
                            </div>
                        </div>
                        <div class="row mb-3">
                            <div class="col-md-4">
                                <label class="form-label">Paid Amount</label>
                                <input type="number" class="form-control" name="paidAmount" value="<%= fee.getPaidAmount() %>" step="0.01">
                            </div>
                            <div class="col-md-4">
                                <label class="form-label">Payment Date</label>
                                <input type="date" class="form-control" name="paymentDate" value="<%= fee.getPaymentDate() != null ? fee.getPaymentDate() : "" %>">
                            </div>
                            <div class="col-md-4">
                                <label class="form-label">Status *</label>
                                <select class="form-select" name="paymentStatus" required>
                                    <option value="Pending" <%= "Pending".equals(fee.getPaymentStatus()) ? "selected" : "" %>>Pending</option>
                                    <option value="Partial" <%= "Partial".equals(fee.getPaymentStatus()) ? "selected" : "" %>>Partial</option>
                                    <option value="Paid" <%= "Paid".equals(fee.getPaymentStatus()) ? "selected" : "" %>>Paid</option>
                                    <option value="Overdue" <%= "Overdue".equals(fee.getPaymentStatus()) ? "selected" : "" %>>Overdue</option>
                                </select>
                            </div>
                        </div>
                        <div class="row mb-3">
                            <div class="col-md-6">
                                <label class="form-label">Academic Year *</label>
                                <input type="text" class="form-control" name="academicYear" value="<%= fee.getAcademicYear() %>" required>
                            </div>
                            <div class="col-md-6">
                                <label class="form-label">Semester *</label>
                                <select class="form-select" name="semester" required>
                                    <option value="Semester 1" <%= "Semester 1".equals(fee.getSemester()) ? "selected" : "" %>>Semester 1</option>
                                    <option value="Semester 2" <%= "Semester 2".equals(fee.getSemester()) ? "selected" : "" %>>Semester 2</option>
                                    <option value="Summer" <%= "Summer".equals(fee.getSemester()) ? "selected" : "" %>>Summer</option>
                                </select>
                            </div>
                        </div>
                        <div class="mb-3">
                            <label class="form-label">Remarks</label>
                            <input type="text" class="form-control" name="remarks" value="<%= fee.getRemarks() != null ? fee.getRemarks() : "" %>">
                        </div>
                        <div class="d-flex justify-content-between">
                            <a href="fees" class="btn btn-secondary"><i class="bi bi-arrow-left"></i> Back</a>
                            <button type="submit" class="btn btn-warning"><i class="bi bi-check-circle"></i> Update Fee</button>
                        </div>
                    </form>
                </div>
            </div>
        </div></div>
    </div>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
