package com.rp.crm.controller;

import com.rp.crm.dao.DepartmentDAO;
import com.rp.crm.dao.DepartmentUserDAO;
import com.rp.crm.model.Department;
import com.rp.crm.model.DepartmentUser;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.sql.SQLException;

/**
 * Servlet for department-specific authentication
 * Handles both login and registration for department access
 */
@WebServlet("/department-auth")
public class DepartmentAuthServlet extends HttpServlet {

    private DepartmentDAO departmentDAO;
    private DepartmentUserDAO departmentUserDAO;

    @Override
    public void init() throws ServletException {
        departmentDAO = new DepartmentDAO();
        departmentUserDAO = new DepartmentUserDAO();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        // Check if staff is logged in
        if (session == null || session.getAttribute("userId") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        // Get department ID from parameter
        String deptIdParam = request.getParameter("deptId");

        if (deptIdParam == null || deptIdParam.isEmpty()) {
            response.sendRedirect("departments");
            return;
        }

        try {
            int departmentId = Integer.parseInt(deptIdParam);
            Department department = departmentDAO.getDepartmentById(departmentId);

            if (department == null) {
                request.setAttribute("errorMessage", "Department not found");
                request.getRequestDispatcher("error-404.jsp").forward(request, response);
                return;
            }

            request.setAttribute("department", department);
            request.getRequestDispatcher("departments/auth.jsp").forward(request, response);

        } catch (NumberFormatException e) {
            response.sendRedirect("departments");
        } catch (SQLException e) {
            e.printStackTrace();
            request.setAttribute("errorMessage", "Error loading department: " + e.getMessage());
            request.getRequestDispatcher("error-500.jsp").forward(request, response);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        // Check if staff is logged in
        if (session == null || session.getAttribute("userId") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        String action = request.getParameter("action");
        String deptIdParam = request.getParameter("deptId");

        if (deptIdParam == null || deptIdParam.isEmpty()) {
            response.sendRedirect("departments");
            return;
        }

        try {
            int departmentId = Integer.parseInt(deptIdParam);
            Department department = departmentDAO.getDepartmentById(departmentId);

            if (department == null) {
                request.setAttribute("errorMessage", "Department not found");
                request.getRequestDispatcher("error-404.jsp").forward(request, response);
                return;
            }

            if ("login".equals(action)) {
                handleLogin(request, response, departmentId, department);
            } else if ("register".equals(action)) {
                handleRegister(request, response, departmentId, department);
            } else {
                response.sendRedirect("departments");
            }

        } catch (NumberFormatException e) {
            response.sendRedirect("departments");
        } catch (SQLException e) {
            e.printStackTrace();
            request.setAttribute("errorMessage", "Database error: " + e.getMessage());
            request.getRequestDispatcher("error-500.jsp").forward(request, response);
        }
    }

    private void handleLogin(HttpServletRequest request, HttpServletResponse response,
            int departmentId, Department department)
            throws SQLException, ServletException, IOException {

        String username = request.getParameter("username");
        String password = request.getParameter("password");

        DepartmentUser user = departmentUserDAO.authenticate(departmentId, username, password);

        if (user != null) {
            // Create department session
            HttpSession deptSession = request.getSession();
            deptSession.setAttribute("deptUserId", user.getDeptUserId());
            deptSession.setAttribute("deptUsername", user.getUsername());
            deptSession.setAttribute("deptFullName", user.getFullName());
            deptSession.setAttribute("currentDepartmentId", departmentId);
            deptSession.setAttribute("currentDepartmentName", department.getDepartmentName());

            // Redirect to department students page
            response.sendRedirect("department-students?deptId=" + departmentId);
        } else {
            request.setAttribute("errorMessage", "Invalid username or password for this department");
            request.setAttribute("department", department);
            request.getRequestDispatcher("departments/auth.jsp").forward(request, response);
        }
    }

    private void handleRegister(HttpServletRequest request, HttpServletResponse response,
            int departmentId, Department department)
            throws SQLException, ServletException, IOException {

        String username = request.getParameter("username");
        String password = request.getParameter("password");
        String confirmPassword = request.getParameter("confirmPassword");
        String email = request.getParameter("email");
        String fullName = request.getParameter("fullName");

        // Validation
        if (password == null || !password.equals(confirmPassword)) {
            request.setAttribute("errorMessage", "Passwords do not match");
            request.setAttribute("department", department);
            request.getRequestDispatcher("departments/auth.jsp").forward(request, response);
            return;
        }

        if (departmentUserDAO.usernameExists(departmentId, username)) {
            request.setAttribute("errorMessage", "Username already exists in this department");
            request.setAttribute("department", department);
            request.getRequestDispatcher("departments/auth.jsp").forward(request, response);
            return;
        }

        if (departmentUserDAO.emailExists(email)) {
            request.setAttribute("errorMessage", "Email already registered");
            request.setAttribute("department", department);
            request.getRequestDispatcher("departments/auth.jsp").forward(request, response);
            return;
        }

        // Create new user
        DepartmentUser newUser = new DepartmentUser();
        newUser.setDepartmentId(departmentId);
        newUser.setUsername(username);
        newUser.setPassword(password);
        newUser.setEmail(email);
        newUser.setFullName(fullName);

        boolean registered = departmentUserDAO.registerUser(newUser);

        if (registered) {
            // Auto-login after registration
            HttpSession deptSession = request.getSession();
            deptSession.setAttribute("deptUserId", newUser.getDeptUserId());
            deptSession.setAttribute("deptUsername", newUser.getUsername());
            deptSession.setAttribute("deptFullName", newUser.getFullName());
            deptSession.setAttribute("currentDepartmentId", departmentId);
            deptSession.setAttribute("currentDepartmentName", department.getDepartmentName());

            response.sendRedirect("department-students?deptId=" + departmentId);
        } else {
            request.setAttribute("errorMessage", "Registration failed. Please try again.");
            request.setAttribute("department", department);
            request.getRequestDispatcher("departments/auth.jsp").forward(request, response);
        }
    }
}
