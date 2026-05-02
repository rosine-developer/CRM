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
    <title>Record Payment - RP Kigali CRM</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.0/font/bootstrap-icons.css">
    <link rel="stylesheet" href="css/styles.css">
</head>
<body>
    <nav class="navbar navbar-expand-lg navbar-dark bg-primary"><div class="container-fluid"><a class="navbar-brand" href="dashboard"><strong>RP Kigali CRM</strong></a></div></nav>
    <div class="container mt-4">
        <div class="row justify-content-center"><div class="col-md-6">
            <div class="card shadow">
                <div class="card-header bg-success text-white"><h4 class="mb-0"><i class="bi bi-cash"></i> Record Payment</h4></div>
                <div class="card-body">
                    <% if (errorMessage != null) { %><div class="alert alert-danger"><%= errorMessage %></div><% } %>

                    <div class="card bg-light mb-4">
                        <div class="card-body">
                            <h5><%= fee.getStudentName() %></h5>
                            <p class="mb-1"><strong>Fee Type:</strong> <%= fee.getFeeType() %></p>
                            <p class="mb-1"><strong>Total Amount:</strong> <%= String.format("%,.0f", fee.getAmount()) %> RWF</p>
                            <p class="mb-1"><strong>Already Paid:</strong> <%= String.format("%,.0f", fee.getPaidAmount()) %> RWF</p>
                            <p class="mb-0"><strong>Balance:</strong> <span class="text-danger fw-bold"><%= String.format("%,.0f", fee.getBalance()) %> RWF</span></p>
                        </div>
                    </div>

                    <form method="post" action="fees">
                        <input type="hidden" name="action" value="pay">
                        <input type="hidden" name="feeId" value="<%= fee.getFeeId() %>">
                        <div class="mb-3">
                            <label for="paymentAmount" class="form-label">Payment Amount (RWF) *</label>
                            <input type="number" class="form-control form-control-lg" id="paymentAmount" name="paymentAmount"
                                step="0.01" max="<%= fee.getBalance() %>" required placeholder="Enter amount">
                            <small class="text-muted">Maximum: <%= String.format("%,.0f", fee.getBalance()) %> RWF</small>
                        </div>
                        <div class="d-flex justify-content-between">
                            <a href="fees" class="btn btn-secondary"><i class="bi bi-arrow-left"></i> Back</a>
                            <button type="submit" class="btn btn-success btn-lg"><i class="bi bi-cash"></i> Record Payment</button>
                        </div>
                    </form>
                </div>
            </div>
        </div></div>
    </div>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
