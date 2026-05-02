<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.*, java.math.BigDecimal, com.rpcrm.model.Fee" %>
<%
    if (session == null || session.getAttribute("userId") == null) { response.sendRedirect("login.jsp"); return; }
    String username = (String) session.getAttribute("username");
    String userRole = (String) session.getAttribute("userRole");
    List<Fee> fees = (List<Fee>) request.getAttribute("fees");
    String statusFilter = (String) request.getAttribute("statusFilter");
    Integer unpaidCount = (Integer) request.getAttribute("unpaidCount");
    BigDecimal totalOutstanding = (BigDecimal) request.getAttribute("totalOutstanding");
    if (fees == null) fees = new ArrayList<>();
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8"><meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Fee Management - RP Kigali CRM</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.0/font/bootstrap-icons.css">
    <link rel="stylesheet" href="css/styles.css">
</head>
<body>
    <nav class="navbar navbar-expand-lg navbar-dark bg-primary">
        <div class="container-fluid">
            <a class="navbar-brand" href="dashboard"><strong>RP Kigali CRM</strong></a>
            <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
                <span class="navbar-toggler-icon"></span>
            </button>
            <div class="collapse navbar-collapse" id="navbarNav">
                <ul class="navbar-nav me-auto">
                    <li class="nav-item"><a class="nav-link" href="dashboard"><i class="bi bi-speedometer2"></i> Dashboard</a></li>
                    <li class="nav-item"><a class="nav-link active" href="fees"><i class="bi bi-cash-coin"></i> Fees</a></li>
                </ul>
                <ul class="navbar-nav">
                    <li class="nav-item dropdown">
                        <a class="nav-link dropdown-toggle" href="#" data-bs-toggle="dropdown">
                            <i class="bi bi-person-circle"></i> <%= username %>
                        </a>
                        <ul class="dropdown-menu dropdown-menu-end">
                            <li><a class="dropdown-item" href="logout"><i class="bi bi-box-arrow-right"></i> Logout</a></li>
                        </ul>
                    </li>
                </ul>
            </div>
        </div>
    </nav>

    <div class="container mt-4">
        <div class="d-flex justify-content-between align-items-center mb-4">
            <h2><i class="bi bi-cash-coin text-success"></i> Fee Management</h2>
            <a href="fees?action=add" class="btn btn-primary"><i class="bi bi-plus-circle"></i> Add Fee</a>
        </div>

        <!-- Summary Cards -->
        <div class="row g-3 mb-4">
            <div class="col-md-6">
                <div class="card border-warning shadow-sm">
                    <div class="card-body text-center">
                        <i class="bi bi-exclamation-circle fs-1 text-warning"></i>
                        <h3 class="mt-2"><%= unpaidCount != null ? unpaidCount : 0 %></h3>
                        <p class="text-muted">Unpaid Fee Records</p>
                    </div>
                </div>
            </div>
            <div class="col-md-6">
                <div class="card border-danger shadow-sm">
                    <div class="card-body text-center">
                        <i class="bi bi-currency-exchange fs-1 text-danger"></i>
                        <h3 class="mt-2"><%= totalOutstanding != null ? String.format("%,.0f", totalOutstanding) : "0" %> RWF</h3>
                        <p class="text-muted">Total Outstanding</p>
                    </div>
                </div>
            </div>
        </div>

        <!-- Filter -->
        <div class="card mb-4">
            <div class="card-body">
                <form method="get" action="fees" class="row g-3 align-items-end">
                    <div class="col-md-4">
                        <label class="form-label">Filter by Status</label>
                        <select name="status" class="form-select">
                            <option value="">All Status</option>
                            <option value="Pending" <%= "Pending".equals(statusFilter) ? "selected" : "" %>>Pending</option>
                            <option value="Partial" <%= "Partial".equals(statusFilter) ? "selected" : "" %>>Partial</option>
                            <option value="Paid" <%= "Paid".equals(statusFilter) ? "selected" : "" %>>Paid</option>
                            <option value="Overdue" <%= "Overdue".equals(statusFilter) ? "selected" : "" %>>Overdue</option>
                        </select>
                    </div>
                    <div class="col-md-2">
                        <button type="submit" class="btn btn-outline-primary w-100">Filter</button>
                    </div>
                </form>
            </div>
        </div>

        <!-- Fees Table -->
        <div class="card">
            <div class="card-body">
                <div class="table-responsive">
                    <table class="table table-hover">
                        <thead class="table-dark">
                            <tr>
                                <th>#</th>
                                <th>Student</th>
                                <th>Fee Type</th>
                                <th>Amount</th>
                                <th>Paid</th>
                                <th>Balance</th>
                                <th>Due Date</th>
                                <th>Status</th>
                                <th>Actions</th>
                            </tr>
                        </thead>
                        <tbody>
                            <% if (fees.isEmpty()) { %>
                                <tr><td colspan="9" class="text-center text-muted">No fee records found</td></tr>
                            <% } else { for (Fee f : fees) { %>
                                <tr>
                                    <td><%= f.getFeeId() %></td>
                                    <td><%= f.getStudentName() %></td>
                                    <td><span class="badge bg-secondary"><%= f.getFeeType() %></span></td>
                                    <td><%= String.format("%,.0f", f.getAmount()) %></td>
                                    <td><%= String.format("%,.0f", f.getPaidAmount()) %></td>
                                    <td><strong class="<%= f.getBalance().compareTo(java.math.BigDecimal.ZERO) > 0 ? "text-danger" : "text-success" %>"><%= String.format("%,.0f", f.getBalance()) %></strong></td>
                                    <td><%= f.getDueDate() %></td>
                                    <td>
                                        <span class="badge bg-<%= "Paid".equals(f.getPaymentStatus()) ? "success" : "Overdue".equals(f.getPaymentStatus()) ? "danger" : "Partial".equals(f.getPaymentStatus()) ? "warning" : "secondary" %>">
                                            <%= f.getPaymentStatus() %>
                                        </span>
                                    </td>
                                    <td>
                                        <% if (!"Paid".equals(f.getPaymentStatus())) { %>
                                            <a href="fees?action=pay&id=<%= f.getFeeId() %>" class="btn btn-sm btn-outline-success" title="Record Payment"><i class="bi bi-cash"></i></a>
                                        <% } %>
                                        <a href="fees?action=edit&id=<%= f.getFeeId() %>" class="btn btn-sm btn-outline-warning" title="Edit"><i class="bi bi-pencil"></i></a>
                                        <form method="post" action="fees" style="display:inline" onsubmit="return confirm('Delete this fee record?')">
                                            <input type="hidden" name="action" value="delete">
                                            <input type="hidden" name="id" value="<%= f.getFeeId() %>">
                                            <button type="submit" class="btn btn-sm btn-outline-danger" title="Delete"><i class="bi bi-trash"></i></button>
                                        </form>
                                    </td>
                                </tr>
                            <% }} %>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
