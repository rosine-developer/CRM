package com.rpcrm.controller;

import com.rpcrm.dao.UserDAO;
import com.rpcrm.dao.StudentDAO;
import com.rpcrm.model.User;
import com.rpcrm.model.Student;

import javax.servlet.ServletException;
import javax.servlet.http.*;
import java.io.IOException;

/**
 * LoginServlet - Handles user authentication
 */

public class LoginServlet extends HttpServlet {

    private UserDAO userDAO;
    private StudentDAO studentDAO;

    @Override
    public void init() throws ServletException {
        userDAO = new UserDAO();
        studentDAO = new StudentDAO();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // Forward to login page
        request.getRequestDispatcher("login.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Get form parameters and trim whitespace
        String username = request.getParameter("username");
        String password = request.getParameter("password");

        // Validate input
        if (username == null || username.trim().isEmpty() ||
                password == null || password.trim().isEmpty()) {
            request.setAttribute("errorMessage", "Username and password are required");
            request.getRequestDispatcher("login.jsp").forward(request, response);
            return;
        }

        // Trim input to prevent whitespace issues
        username = username.trim();
        password = password.trim();

        // Validate user credentials
        User user = userDAO.validateUser(username, password);

        if (user != null) {
            // Create session
            HttpSession session = request.getSession();
            session.setAttribute("userId", user.getUserId());
            session.setAttribute("username", user.getUsername());
            session.setAttribute("userRole", user.getRole());
            session.setAttribute("userEmail", user.getEmail());

            // Set session timeout (30 minutes)
            session.setMaxInactiveInterval(30 * 60);

            System.out.println("User logged in: " + username + " (Role: " + user.getRole() + ")");

            // Redirect to dashboard
            response.sendRedirect("dashboard");
        } else {
            // Check if it's a student login
            Student student = studentDAO.validateStudent(username, password);

            if (student != null) {
                // Create session for student
                HttpSession session = request.getSession();
                session.setAttribute("userId", student.getStudentId()); // Use student ID as userId
                session.setAttribute("username", student.getName()); // Use student name as username for display
                session.setAttribute("userRole", "Student");
                session.setAttribute("userEmail", student.getEmail());
                session.setAttribute("studentId", student.getStudentId());

                // Set session timeout (30 minutes)
                session.setMaxInactiveInterval(30 * 60);

                System.out.println("Student logged in: " + student.getName());

                // Redirect to student portal
                response.sendRedirect("students?action=portal");
            } else {
                // Login failed
                request.setAttribute("errorMessage", "Invalid username or password");
                request.getRequestDispatcher("login.jsp").forward(request, response);
            }
        }
    }
}
