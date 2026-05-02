<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <!DOCTYPE html>
    <html lang="en">

    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Register - RP Kigali CRM</title>
        <meta name="description" content="Create a new account for the RP Kigali College CRM System">
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
        <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap"
            rel="stylesheet">
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
        <link rel="stylesheet" href="css/styles.css">
        <style>
            * {
                margin: 0;
                padding: 0;
                box-sizing: border-box;
            }

            body {
                font-family: 'Inter', sans-serif;
                background: linear-gradient(135deg, #0c522b 0%, #58079b 100%);
                min-height: 100vh;
                display: flex;
                align-items: center;
                justify-content: center;
                position: relative;
                overflow-y: auto;
                overflow-x: hidden;
                padding: 40px 0;
            }

            /* Animated background orbs */
            body::before,
            body::after {
                content: '';
                position: absolute;
                border-radius: 50%;
                filter: blur(80px);
                opacity: 0.3;
                animation: float 8s ease-in-out infinite;
            }

            body::before {
                width: 400px;
                height: 400px;
                background: #764ba2;
                top: -100px;
                right: -100px;
            }

            body::after {
                width: 350px;
                height: 350px;
                background: #0c522b;
                bottom: -80px;
                left: -80px;
                animation-delay: -4s;
            }

            @keyframes float {

                0%,
                100% {
                    transform: translate(0, 0) scale(1);
                }

                25% {
                    transform: translate(30px, -30px) scale(1.05);
                }

                50% {
                    transform: translate(-20px, 20px) scale(0.95);
                }

                75% {
                    transform: translate(15px, 15px) scale(1.02);
                }
            }

            @keyframes fadeInUp {
                from {
                    opacity: 0;
                    transform: translateY(30px);
                }

                to {
                    opacity: 1;
                    transform: translateY(0);
                }
            }

            @keyframes shimmer {
                0% {
                    background-position: -200% center;
                }

                100% {
                    background-position: 200% center;
                }
            }

            .register-container {
                background: rgba(255, 255, 255, 0.95);
                backdrop-filter: blur(20px);
                -webkit-backdrop-filter: blur(20px);
                border: 1px solid rgba(255, 255, 255, 0.3);
                border-radius: 20px;
                box-shadow: 0 20px 60px rgba(0, 0, 0, 0.25),
                    0 0 0 1px rgba(255, 255, 255, 0.1) inset;
                padding: 40px 36px;
                max-width: 480px;
                width: 100%;
                position: relative;
                z-index: 1;
                animation: fadeInUp 0.6s ease-out;
            }

            .college-logo {
                text-align: center;
                margin-bottom: 24px;
            }

            .college-logo img {
                filter: drop-shadow(0 2px 4px rgba(0, 0, 0, 0.1));
                transition: transform 0.3s ease;
            }

            .college-logo img:hover {
                transform: scale(1.05);
            }

            .college-logo p {
                color: #6c757d;
                font-size: 14px;
                font-weight: 400;
                margin-top: 8px;
            }

            .page-title {
                text-align: center;
                margin-bottom: 24px;
            }

            .page-title h3 {
                font-weight: 700;
                font-size: 1.5rem;
                background: linear-gradient(135deg, #0c522b, #58079b);
                -webkit-background-clip: text;
                -webkit-text-fill-color: transparent;
                background-clip: text;
                margin-bottom: 4px;
            }

            .page-title p {
                color: #888;
                font-size: 0.85rem;
            }

            .form-label {
                font-weight: 500;
                color: #374151;
                font-size: 0.875rem;
                margin-bottom: 6px;
            }

            .form-control {
                border: 2px solid #e5e7eb;
                border-radius: 10px;
                padding: 10px 14px 10px 42px;
                font-size: 0.9rem;
                transition: all 0.3s ease;
                background-color: #fafbfc;
            }

            .form-control:focus {
                border-color: #58079b;
                box-shadow: 0 0 0 3px rgba(88, 7, 155, 0.12);
                background-color: #fff;
            }

            .form-control::placeholder {
                color: #adb5bd;
            }

            .input-group-custom {
                position: relative;
            }

            .input-icon {
                position: absolute;
                left: 14px;
                top: 50%;
                transform: translateY(-50%);
                color: #9ca3af;
                font-size: 0.9rem;
                z-index: 4;
                transition: color 0.3s ease;
            }

            .input-group-custom:focus-within .input-icon {
                color: #58079b;
            }

            .form-select {
                border: 2px solid #e5e7eb;
                border-radius: 10px;
                padding: 10px 14px 10px 42px;
                font-size: 0.9rem;
                transition: all 0.3s ease;
                background-color: #fafbfc;
                appearance: auto;
            }

            .form-select:focus {
                border-color: #58079b;
                box-shadow: 0 0 0 3px rgba(88, 7, 155, 0.12);
                background-color: #fff;
            }

            .btn-register {
                background: linear-gradient(135deg, #0b4230d7 0%, #500781 100%);
                background-size: 200% auto;
                border: none;
                padding: 12px;
                font-weight: 600;
                font-size: 1rem;
                border-radius: 10px;
                color: #fff;
                position: relative;
                overflow: hidden;
                transition: all 0.3s ease;
            }

            .btn-register:hover {
                transform: translateY(-2px);
                box-shadow: 0 8px 25px rgba(88, 7, 155, 0.35);
                background-position: right center;
                color: #fff;
            }

            .btn-register:active {
                transform: translateY(0px);
            }

            .btn-register .spinner-border {
                display: none;
            }

            .btn-register.loading .spinner-border {
                display: inline-block;
            }

            .btn-register.loading .btn-text {
                display: none;
            }

            .login-link {
                text-align: center;
                margin-top: 20px;
                padding-top: 16px;
                border-top: 1px solid #f0f0f0;
            }

            .login-link a {
                color: #58079b;
                font-weight: 600;
                text-decoration: none;
                transition: all 0.3s ease;
                position: relative;
            }

            .login-link a::after {
                content: '';
                position: absolute;
                bottom: -2px;
                left: 0;
                width: 0;
                height: 2px;
                background: linear-gradient(135deg, #0c522b, #58079b);
                transition: width 0.3s ease;
            }

            .login-link a:hover::after {
                width: 100%;
            }

            .login-link a:hover {
                color: #0c522b;
            }

            .alert {
                border-radius: 10px;
                border: none;
                font-size: 0.875rem;
                animation: fadeInUp 0.3s ease-out;
            }

            .alert-success {
                background: linear-gradient(135deg, #d1fae5, #a7f3d0);
                color: #065f46;
            }

            .alert-danger {
                background: linear-gradient(135deg, #fee2e2, #fecaca);
                color: #991b1b;
            }

            .password-requirements {
                font-size: 0.75rem;
                color: #9ca3af;
                margin-top: 4px;
            }

            .mb-3 {
                margin-bottom: 14px !important;
            }

            /* Responsive */
            @media (max-width: 576px) {
                .register-container {
                    margin: 16px;
                    padding: 28px 20px;
                }
            }
        </style>
    </head>

    <body>
        <div class="register-container">
            <div class="college-logo">
                <img src="logo.png" alt="RP logo" width="180" height="90">
            </div>

            <div class="page-title">
                <h3>Create Account</h3>
                <p>Join the RP Kigali CRM System</p>
            </div>

            <% if (request.getAttribute("successMessage") !=null) { %>
                <div class="alert alert-success alert-dismissible fade show" role="alert">
                    <i class="fas fa-check-circle me-2"></i>
                    <%= request.getAttribute("successMessage") %>
                        <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                </div>
                <% } %>

                    <% if (request.getAttribute("errorMessage") !=null) { %>
                        <div class="alert alert-danger alert-dismissible fade show" role="alert">
                            <i class="fas fa-exclamation-circle me-2"></i>
                            <%= request.getAttribute("errorMessage") %>
                                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                        </div>
                        <% } %>

                            <form action="register" method="post" id="registerForm">
                                <div class="mb-3">
                                    <label for="username" class="form-label">Username</label>
                                    <div class="input-group-custom">
                                        <i class="fas fa-user input-icon"></i>
                                        <input type="text" class="form-control" id="username" name="username"
                                            placeholder="Choose a username" required autofocus
                                            value="<%= request.getAttribute("username") != null ? request.getAttribute("username") : "" %>">
                                    </div>
                                </div>

                                <div class="mb-3">
                                    <label for="email" class="form-label">Email Address</label>
                                    <div class="input-group-custom">
                                        <i class="fas fa-envelope input-icon"></i>
                                        <input type="email" class="form-control" id="email" name="email"
                                            placeholder="Enter your email" required value="<%= request.getAttribute("email") != null ? request.getAttribute("email") : "" %>">
                                    </div>
                                </div>

                                <div class="mb-3">
                                    <label for="password" class="form-label">Password</label>
                                    <div class="input-group-custom">
                                        <i class="fas fa-lock input-icon"></i>
                                        <input type="password" class="form-control" id="password" name="password"
                                            placeholder="Create a password" required minlength="4">
                                    </div>
                                    <div class="password-requirements">Minimum 4 characters</div>
                                </div>

                                <div class="mb-3">
                                    <label for="confirmPassword" class="form-label">Confirm Password</label>
                                    <div class="input-group-custom">
                                        <i class="fas fa-shield-halved input-icon"></i>
                                        <input type="password" class="form-control" id="confirmPassword"
                                            name="confirmPassword" placeholder="Confirm your password" required
                                            minlength="4">
                                    </div>
                                </div>

                                <div class="mb-3">
                                    <label for="role" class="form-label">Role</label>
                                    <div class="input-group-custom">
                                        <i class="fas fa-user-tag input-icon"></i>
                                        <select class="form-select" id="role" name="role" required>
                                            <option value="" disabled selected>Select your role</option>
                                            <option value="Staff" <%= "Staff".equals(request.getAttribute("role")) ? "selected" : "" %>>Staff</option>
                                            <option value="Admission Officer" <%= "Admission Officer".equals(request.getAttribute("role")) ? "selected" : "" %>>Admission Officer</option>
                                        </select>
                                    </div>
                                </div>

                                <button type="submit" class="btn btn-register w-100" id="registerBtn">
                                    <span class="spinner-border spinner-border-sm me-2" role="status"
                                        aria-hidden="true"></span>
                                    <span class="btn-text"><i class="fas fa-user-plus me-2"></i>Create Account</span>
                                </button>
                            </form>

                            <div class="login-link">
                                <span style="color: #6c757d;">Already have an account?</span>
                                <a href="login.jsp">Sign In</a>
                            </div>
        </div>

        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
        <script>
            // Client-side password match validation
            document.getElementById('registerForm').addEventListener('submit', function (e) {
                var password = document.getElementById('password').value;
                var confirmPassword = document.getElementById('confirmPassword').value;

                if (password !== confirmPassword) {
                    e.preventDefault();
                    // Create or update error alert
                    var existingAlert = document.querySelector('.alert-danger');
                    if (existingAlert) {
                        existingAlert.querySelector('span, .alert-text') &&
                            (existingAlert.innerHTML = '<i class="fas fa-exclamation-circle me-2"></i>Passwords do not match<button type="button" class="btn-close" data-bs-dismiss="alert"></button>');
                    } else {
                        var alertDiv = document.createElement('div');
                        alertDiv.className = 'alert alert-danger alert-dismissible fade show';
                        alertDiv.setAttribute('role', 'alert');
                        alertDiv.innerHTML = '<i class="fas fa-exclamation-circle me-2"></i>Passwords do not match<button type="button" class="btn-close" data-bs-dismiss="alert"></button>';
                        document.getElementById('registerForm').insertAdjacentElement('beforebegin', alertDiv);
                    }
                    document.getElementById('confirmPassword').focus();
                    return false;
                }

                // Show loading state
                document.getElementById('registerBtn').classList.add('loading');
            });
        </script>
    </body>

    </html>