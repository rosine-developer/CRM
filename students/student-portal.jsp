<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ page import="com.rpcrm.model.Student" %>
        <% if (session==null || session.getAttribute("userId")==null) { response.sendRedirect("../login.jsp"); return; }
            Student student=(Student) request.getAttribute("student"); if (student==null) {
            response.sendRedirect("../login.jsp"); return; } %>
            <!DOCTYPE html>
            <html lang="en">

            <head>
                <meta charset="UTF-8">
                <meta name="viewport" content="width=device-width, initial-scale=1.0">
                <title>Student Portal - <%= student.getName() %>
                </title>
                <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
                <link rel="stylesheet"
                    href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.0/font/bootstrap-icons.css">
                <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800&display=swap"
                    rel="stylesheet">
                <style>
                    :root {
                        --primary-gradient: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
                        --glass-bg: rgba(255, 255, 255, 0.95);
                        --glass-border: 1px solid rgba(255, 255, 255, 0.3);
                        --card-shadow: 0 10px 30px rgba(0, 0, 0, 0.1);
                    }

                    body {
                        background: linear-gradient(135deg, #f5f7fa 0%, #c3cfe2 100%);
                        font-family: 'Inter', sans-serif;
                        min-height: 100vh;
                    }

                    .navbar {
                        background: var(--glass-bg);
                        backdrop-filter: blur(10px);
                        box-shadow: 0 2px 10px rgba(0, 0, 0, 0.05);
                    }

                    .profile-header {
                        background: var(--primary-gradient);
                        color: white;
                        padding: 3rem 0;
                        margin-bottom: 2rem;
                        position: relative;
                        overflow: hidden;
                    }

                    .profile-header::before {
                        content: '';
                        position: absolute;
                        top: 0;
                        left: 0;
                        right: 0;
                        bottom: 0;
                        background: url("data:image/svg+xml,%3Csvg width='100' height='100' viewBox='0 0 100 100' xmlns='http://www.w3.org/2000/svg'%3E%3Cpath d='M11 18c3.866 0 7-3.134 7-7s-3.134-7-7-7-7 3.134-7 7 3.134 7 7 7zm48 25c3.866 0 7-3.134 7-7s-3.134-7-7-7-7 3.134-7 7 3.134 7 7 7zm-43-7c1.657 0 3-1.343 3-3s-1.343-3-3-3-3 1.343-3 3 1.343 3 3 3zm63 31c1.657 0 3-1.343 3-3s-1.343-3-3-3-3 1.343-3 3 1.343 3 3 3zM34 90c1.657 0 3-1.343 3-3s-1.343-3-3-3-3 1.343-3 3 1.343 3 3 3zm56-76c1.657 0 3-1.343 3-3s-1.343-3-3-3-3 1.343-3 3 1.343 3 3 3zM12 86c2.21 0 4-1.79 4-4s-1.79-4-4-4-4 1.79-4 4 1.79 4 4 4zm28-65c2.21 0 4-1.79 4-4s-1.79-4-4-4-4 1.79-4 4 1.79 4 4 4zm23-11c2.76 0 5-2.24 5-5s-2.24-5-5-5-5 2.24-5 5 2.24 5 5 5zm-6 60c2.21 0 4-1.79 4-4s-1.79-4-4-4-4 1.79-4 4 1.79 4 4 4zm29 22c2.76 0 5-2.24 5-5s-2.24-5-5-5-5 2.24-5 5 2.24 5 5 5zM32 63c2.76 0 5-2.24 5-5s-2.24-5-5-5-5 2.24-5 5 2.24 5 5 5zm57-13c2.76 0 5-2.24 5-5s-2.24-5-5-5-5 2.24-5 5 2.24 5 5 5zm-9-21c1.105 0 2-.895 2-2s-.895-2-2-2-2 .895-2 2 .895 2 2 2zM60 91c1.105 0 2-.895 2-2s-.895-2-2-2-2 .895-2 2 .895 2 2 2zM35 41c1.105 0 2-.895 2-2s-.895-2-2-2-2 .895-2 2 .895 2 2 2zM12 60c1.105 0 2-.895 2-2s-.895-2-2-2-2 .895-2 2 .895 2 2 2z' fill='%23ffffff' fill-opacity='0.1' fill-rule='evenodd'/%3E%3C/svg%3E");
                    }

                    .avatar-circle {
                        width: 100px;
                        height: 100px;
                        border-radius: 50%;
                        background: white;
                        color: #667eea;
                        font-size: 2.5rem;
                        font-weight: 700;
                        display: flex;
                        align-items: center;
                        justify-content: center;
                        margin-right: 2rem;
                        box-shadow: 0 5px 15px rgba(0, 0, 0, 0.2);
                    }

                    .info-card {
                        background: white;
                        border-radius: 15px;
                        padding: 2rem;
                        box-shadow: var(--card-shadow);
                        height: 100%;
                        transition: transform 0.3s ease;
                    }

                    .info-card:hover {
                        transform: translateY(-5px);
                    }

                    .info-label {
                        color: #6c757d;
                        font-size: 0.85rem;
                        text-transform: uppercase;
                        letter-spacing: 1px;
                        margin-bottom: 0.5rem;
                    }

                    .info-value {
                        font-size: 1.1rem;
                        font-weight: 600;
                        color: #2d3748;
                        margin-bottom: 1.5rem;
                    }

                    .status-badge {
                        padding: 0.5rem 1rem;
                        border-radius: 50px;
                        font-weight: 600;
                        font-size: 0.9rem;
                    }

                    .status-Active {
                        background: #d1fae5;
                        color: #065f46;
                    }

                    .status-Inactive {
                        background: #fee2e2;
                        color: #991b1b;
                    }

                    .status-Graduated {
                        background: #ffedd5;
                        color: #9a3412;
                    }

                    .action-btn {
                        padding: 1rem;
                        border-radius: 10px;
                        border: 2px solid transparent;
                        transition: all 0.3s ease;
                        text-align: center;
                        display: block;
                        text-decoration: none;
                        color: #4a5568;
                        background: #f7fafc;
                    }

                    .action-btn:hover {
                        border-color: #667eea;
                        background: white;
                        transform: translateY(-2px);
                        color: #667eea;
                    }

                    .action-icon {
                        font-size: 2rem;
                        margin-bottom: 0.5rem;
                        display: block;
                    }
                </style>
            </head>

            <body>

                <nav class="navbar navbar-expand-lg">
                    <div class="container">
                        <a class="navbar-brand fw-bold" href="#">
                            <i class="bi bi-mortarboard-fill text-primary"></i> RP Kigali Portal
                        </a>
                        <div class="d-flex align-items-center">
                            <span class="me-3 fw-medium">
                                <%= student.getName() %>
                            </span>
                            <a href="../logout" class="btn btn-outline-danger btn-sm">
                                <i class="bi bi-box-arrow-right"></i> Logout
                            </a>
                        </div>
                    </div>
                </nav>

                <div class="profile-header">
                    <div class="container">
                        <div class="d-flex align-items-center">
                            <div class="avatar-circle">
                                <%= student.getName().substring(0, 1).toUpperCase() %>
                            </div>
                            <div>
                                <h1 class="fw-bold mb-1">Welcome, <%= student.getName() %>
                                </h1>
                                <p class="mb-0 opacity-75">Student ID: <%= student.getStudentId() %>
                                </p>
                                <span class="badge mt-2 status-<%= student.getStatus() %>">
                                    <%= student.getStatus() %>
                                </span>
                            </div>
                        </div>
                    </div>
                </div>

                <div class="container pb-5">
                    <div class="row g-4">
                        <!-- Academic Information -->
                        <div class="col-lg-8">
                            <div class="info-card">
                                <h3 class="fw-bold mb-4">
                                    <i class="bi bi-person-lines-fill text-primary me-2"></i>
                                    Academic Profile
                                </h3>

                                <div class="row">
                                    <div class="col-md-6">
                                        <div class="mb-4">
                                            <div class="info-label">Program</div>
                                            <div class="info-value">
                                                <i class="bi bi-book me-2 text-muted"></i>
                                                <%= student.getProgram() %>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="col-md-6">
                                        <div class="mb-4">
                                            <div class="info-label">Current Year</div>
                                            <div class="info-value">
                                                <i class="bi bi-calendar-event me-2 text-muted"></i>
                                                Year <%= student.getYear() %>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="col-md-6">
                                        <div class="mb-4">
                                            <div class="info-label">Email Address</div>
                                            <div class="info-value">
                                                <i class="bi bi-envelope me-2 text-muted"></i>
                                                <%= student.getEmail() %>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="col-md-6">
                                        <div class="mb-4">
                                            <div class="info-label">Phone Number</div>
                                            <div class="info-value">
                                                <i class="bi bi-phone me-2 text-muted"></i>
                                                <%= student.getPhone() !=null ? student.getPhone() : "N/A" %>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="col-md-6">
                                        <div class="mb-4">
                                            <div class="info-label">Enrollment Date</div>
                                            <div class="info-value">
                                                <i class="bi bi-calendar-check me-2 text-muted"></i>
                                                <%= student.getEnrollmentDate() %>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="col-md-6">
                                        <div class="mb-4">
                                            <div class="info-label">Account Status</div>
                                            <div class="info-value">
                                                <i class="bi bi-shield-check me-2 text-muted"></i>
                                                <%= student.getStatus() %>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>

                        <!-- Quick Actions -->
                        <div class="col-lg-4">
                            <div class="info-card">
                                <h3 class="fw-bold mb-4">
                                    <i class="bi bi-lightning-charge-fill text-warning me-2"></i>
                                    Quick Actions
                                </h3>

                                <div class="d-grid gap-3">
                                    <a href="#" class="action-btn">
                                        <i class="bi bi-file-earmark-text action-icon text-primary"></i>
                                        <div class="fw-bold">View Grades</div>
                                        <small class="text-muted">Check your academic performance</small>
                                    </a>

                                    <a href="#" class="action-btn">
                                        <i class="bi bi-calendar-week action-icon text-success"></i>
                                        <div class="fw-bold">Class Schedule</div>
                                        <small class="text-muted">View your weekly timetable</small>
                                    </a>

                                    <a href="#" class="action-btn">
                                        <i class="bi bi-pencil-square action-icon text-info"></i>
                                        <div class="fw-bold">Update Profile</div>
                                        <small class="text-muted">Edit contact information</small>
                                    </a>

                                    <a href="#" class="action-btn">
                                        <i class="bi bi-file-earmark-pdf action-icon text-danger"></i>
                                        <div class="fw-bold">Download Transcript</div>
                                        <small class="text-muted">Get your unofficial transcript</small>
                                    </a>
                                </div>
                            </div>
                        </div>

                        <!-- Announcements Placeholder -->
                        <div class="col-12">
                            <div class="info-card">
                                <h3 class="fw-bold mb-4">
                                    <i class="bi bi-megaphone-fill text-danger me-2"></i>
                                    Announcements
                                </h3>
                                <div class="alert alert-info border-0 rounded-3 shadow-sm">
                                    <h5 class="fw-bold"><i class="bi bi-info-circle-fill me-2"></i> Semester
                                        Registration Open</h5>
                                    <p class="mb-0">Registration for the upcoming semester is now open. Please complete
                                        your course selection by the end of the week.</p>
                                </div>
                                <div class="alert alert-warning border-0 rounded-3 shadow-sm mt-3">
                                    <h5 class="fw-bold"><i class="bi bi-exclamation-triangle-fill me-2"></i> Library
                                        Maintenance</h5>
                                    <p class="mb-0">The digital library will be undergoing maintenance this Saturday
                                        from 10 AM to 2 PM.</p>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>

                <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
            </body>

            </html>