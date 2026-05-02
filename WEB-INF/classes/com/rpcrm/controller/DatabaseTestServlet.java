package com.rpcrm.controller;

import com.rpcrm.config.DatabaseConfig;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.ResultSet;
import java.sql.Statement;

/**
 * Database Test Servlet
 * Tests database connectivity and displays table information
 */
@WebServlet("/test-db")
public class DatabaseTestServlet extends HttpServlet {
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        response.setContentType("text/html;charset=UTF-8");
        PrintWriter out = response.getWriter();
        
        out.println("<!DOCTYPE html>");
        out.println("<html>");
        out.println("<head>");
        out.println("<title>Database Connection Test</title>");
        out.println("<link href='https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css' rel='stylesheet'>");
        out.println("<style>");
        out.println("body { padding: 40px; background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); min-height: 100vh; }");
        out.println(".test-container { background: white; border-radius: 15px; padding: 40px; box-shadow: 0 10px 40px rgba(0,0,0,0.2); }");
        out.println(".success { color: #28a745; font-weight: bold; }");
        out.println(".error { color: #dc3545; font-weight: bold; }");
        out.println("</style>");
        out.println("</head>");
        out.println("<body>");
        out.println("<div class='container'>");
        out.println("<div class='test-container'>");
        out.println("<h1 class='mb-4'>🔍 Database Connection Test</h1>");
        
        Connection conn = null;
        try {
            // Test connection
            out.println("<div class='alert alert-info'>Testing database connection...</div>");
            conn = DatabaseConfig.getConnection();
            
            if (conn != null && !conn.isClosed()) {
                out.println("<div class='alert alert-success'>");
                out.println("<h4 class='success'>✓ Database Connection Successful!</h4>");
                out.println("<p>Connected to: <code>" + conn.getMetaData().getURL() + "</code></p>");
                out.println("<p>Database: <code>" + conn.getCatalog() + "</code></p>");
                out.println("<p>Driver: <code>" + conn.getMetaData().getDriverName() + " " + 
                           conn.getMetaData().getDriverVersion() + "</code></p>");
                out.println("</div>");
                
                // Test tables
                out.println("<h3 class='mt-4'>Database Tables:</h3>");
                out.println("<table class='table table-striped'>");
                out.println("<thead><tr><th>Table Name</th><th>Record Count</th></tr></thead>");
                out.println("<tbody>");
                
                String[] tables = {"users", "students", "applicants", "alumni"};
                Statement stmt = conn.createStatement();
                
                for (String table : tables) {
                    try {
                        ResultSet rs = stmt.executeQuery("SELECT COUNT(*) as count FROM " + table);
                        if (rs.next()) {
                            int count = rs.getInt("count");
                            out.println("<tr><td><strong>" + table + "</strong></td><td>" + count + " records</td></tr>");
                        }
                        rs.close();
                    } catch (Exception e) {
                        out.println("<tr><td><strong>" + table + "</strong></td><td class='error'>Error: " + e.getMessage() + "</td></tr>");
                    }
                }
                
                stmt.close();
                out.println("</tbody></table>");
                
                // Test users
                out.println("<h3 class='mt-4'>Test User Accounts:</h3>");
                out.println("<table class='table table-bordered'>");
                out.println("<thead><tr><th>Username</th><th>Email</th><th>Role</th></tr></thead>");
                out.println("<tbody>");
                
                Statement userStmt = conn.createStatement();
                ResultSet userRs = userStmt.executeQuery("SELECT username, email, role FROM users ORDER BY role");
                
                while (userRs.next()) {
                    out.println("<tr>");
                    out.println("<td><code>" + userRs.getString("username") + "</code></td>");
                    out.println("<td>" + userRs.getString("email") + "</td>");
                    out.println("<td><span class='badge bg-primary'>" + userRs.getString("role") + "</span></td>");
                    out.println("</tr>");
                }
                
                userRs.close();
                userStmt.close();
                out.println("</tbody></table>");
                
                out.println("<div class='alert alert-success mt-4'>");
                out.println("<h5>✓ All Systems Ready!</h5>");
                out.println("<p>Your CRM system is properly configured and ready to use.</p>");
                out.println("<a href='login.jsp' class='btn btn-primary'>Go to Login Page</a>");
                out.println("</div>");
                
            } else {
                out.println("<div class='alert alert-danger'>");
                out.println("<h4 class='error'>✗ Connection Failed</h4>");
                out.println("<p>Could not establish database connection.</p>");
                out.println("</div>");
            }
            
        } catch (Exception e) {
            out.println("<div class='alert alert-danger'>");
            out.println("<h4 class='error'>✗ Database Error</h4>");
            out.println("<p><strong>Error Type:</strong> " + e.getClass().getName() + "</p>");
            out.println("<p><strong>Message:</strong> " + e.getMessage() + "</p>");
            out.println("<h5 class='mt-3'>Troubleshooting:</h5>");
            out.println("<ul>");
            out.println("<li>Ensure MySQL server is running (XAMPP or standalone)</li>");
            out.println("<li>Verify database 'rp_crm' exists</li>");
            out.println("<li>Check database credentials in DatabaseConfig.java</li>");
            out.println("<li>Ensure MySQL Connector JAR is in WEB-INF/lib</li>");
            out.println("</ul>");
            out.println("</div>");
            e.printStackTrace(out);
        } finally {
            DatabaseConfig.closeConnection(conn);
        }
        
        out.println("</div>");
        out.println("</div>");
        out.println("</body>");
        out.println("</html>");
    }
}
