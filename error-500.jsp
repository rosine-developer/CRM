<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isErrorPage="true" %>
    <% if(exception !=null) { System.err.println("CRITICAL ERROR CAUSING 500 PAGE:");
        exception.printStackTrace(System.err); } %>
        <!DOCTYPE html>
        <html lang="en">

        <head>
            <meta charset="UTF-8">
            <meta name="viewport" content="width=device-width, initial-scale=1.0">
            <title>500 - Internal Server Error</title>
            <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
            <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.0/font/bootstrap-icons.css">
            <style>
                body {
                    background: linear-gradient(135deg, #f093fb 0%, #f5576c 100%);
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
                    max-width: 700px;
                    width: 100%;
                    text-align: center;
                }

                .error-icon {
                    font-size: 120px;
                    color: #f5576c;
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
                    background: linear-gradient(135deg, #f093fb 0%, #f5576c 100%);
                    border: none;
                    padding: 12px 30px;
                    font-weight: 600;
                    color: white;
                }

                .btn-home:hover {
                    transform: translateY(-2px);
                    box-shadow: 0 5px 15px rgba(245, 87, 108, 0.4);
                    color: white;
                }

                .error-details {
                    background: #f8f9fa;
                    border-radius: 8px;
                    padding: 20px;
                    margin-top: 30px;
                    text-align: left;
                }

                .error-details pre {
                    background: white;
                    padding: 15px;
                    border-radius: 5px;
                    overflow-x: auto;
                    font-size: 12px;
                    max-height: 200px;
                }
            </style>
        </head>

        <body>
            <div class="error-container">
                <i class="bi bi-x-octagon error-icon"></i>
                <div class="error-code">500</div>
                <div class="error-message">Internal Server Error</div>
                <p class="text-muted mb-4">
                    Oops! Something went wrong on our end. We're working to fix it.
                </p>

                <div class="d-grid gap-2 d-md-flex justify-content-md-center">
                    <a href="<%= request.getContextPath() %>/login.jsp" class="btn btn-home">
                        <i class="bi bi-house-door"></i> Go to Login
                    </a>
                    <% if (session !=null && session.getAttribute("userId") !=null) { %>
                        <a href="<%= request.getContextPath() %>/dashboard" class="btn btn-outline-danger">
                            <i class="bi bi-speedometer2"></i> Go to Dashboard
                        </a>
                        <% } %>
                </div>

                <div class="error-details">
                    <h5><i class="bi bi-info-circle"></i> Troubleshooting Tips</h5>
                    <ul class="text-start">
                        <li>Verify that MySQL server is running</li>
                        <li>Check database connection settings in DatabaseConfig.java</li>
                        <li>Ensure the <code>rp_crm</code> database exists</li>
                        <li>Verify MySQL Connector JAR is in WEB-INF/lib</li>
                        <li>Check Tomcat logs for detailed error information</li>
                    </ul>

                    <% if (exception !=null) { %>
                        <div class="mt-3">
                            <h6>Error Details:</h6>
                            <pre><%= exception.getClass().getName() %>: <%= exception.getMessage() != null ? exception.getMessage() : "No message available" %></pre>
                        </div>
                        <% } %>
                </div>
            </div>

            <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
        </body>

        </html>