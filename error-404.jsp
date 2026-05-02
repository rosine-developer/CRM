<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <!DOCTYPE html>
    <html lang="en">

    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>404 - Page Not Found</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
        <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.0/font/bootstrap-icons.css">
        <style>
            body {
                background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
                min-height: 100vh;
                display: flex;
                align-items: center;
                justify-content: center;
            }

            .error-container {
                background: white;
                border-radius: 15px;
                box-shadow: 0 10px 40px rgba(0, 0, 0, 0.2);
                padding: 60px 40px;
                max-width: 600px;
                width: 100%;
                text-align: center;
            }

            .error-icon {
                font-size: 120px;
                color: #667eea;
                margin-bottom: 20px;
            }

            .error-code {
                font-size: 72px;
                font-weight: bold;
                color: #333;
                margin-bottom: 10px;
            }

            .error-message {
                font-size: 24px;
                color: #6c757d;
                margin-bottom: 30px;
            }

            .btn-home {
                background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
                border: none;
                padding: 12px 30px;
                font-weight: 600;
                color: white;
            }

            .btn-home:hover {
                transform: translateY(-2px);
                box-shadow: 0 5px 15px rgba(102, 126, 234, 0.4);
                color: white;
            }
        </style>
    </head>

    <body>
        <div class="error-container">
            <i class="bi bi-exclamation-triangle error-icon"></i>
            <div class="error-code">404</div>
            <div class="error-message">Page Not Found</div>
            <p class="text-muted mb-4">
                The page you are looking for doesn't exist or has been moved.
            </p>
            <div class="d-grid gap-2 d-md-flex justify-content-md-center">
                <a href="<%= request.getContextPath() %>/login.jsp" class="btn btn-home">
                    <i class="bi bi-house-door"></i> Go to Login
                </a>
                <% if (session !=null && session.getAttribute("userId") !=null) { %>
                    <a href="<%= request.getContextPath() %>/dashboard" class="btn btn-outline-primary">
                        <i class="bi bi-speedometer2"></i> Go to Dashboard
                    </a>
                    <% } %>
            </div>
            <div class="mt-4">
                <small class="text-muted">
                    <strong>Requested URL:</strong>
                    <%= request.getAttribute("javax.servlet.error.request_uri") !=null ?
                        request.getAttribute("javax.servlet.error.request_uri") : "Unknown" %>
                </small>
            </div>
        </div>

        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    </body>

    </html>