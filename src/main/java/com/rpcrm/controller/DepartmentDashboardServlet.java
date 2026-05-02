package com.rpcrm.controller;

import com.rpcrm.dao.DepartmentDAO;
import com.rpcrm.model.Department;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.sql.SQLException;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

/**
 * Servlet for displaying departments dashboard
 * Shows all departments after staff login
 */
public class DepartmentDashboardServlet extends HttpServlet {

    private DepartmentDAO departmentDAO;

    @Override
    public void init() throws ServletException {
        departmentDAO = new DepartmentDAO();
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

        try {
            // Get all departments
            List<Department> departments = departmentDAO.getAllDepartments();

            // Get student count for each department
            Map<Integer, Integer> studentCounts = new HashMap<>();
            for (Department dept : departments) {
                int count = departmentDAO.getStudentCountByDepartment(dept.getDepartmentId());
                studentCounts.put(dept.getDepartmentId(), count);
            }

            request.setAttribute("departments", departments);
            request.setAttribute("studentCounts", studentCounts);

            // Forward to department dashboard JSP
            request.getRequestDispatcher("departments/dashboard.jsp").forward(request, response);

        } catch (SQLException e) {
            e.printStackTrace();
            request.setAttribute("errorMessage", "Error loading departments: " + e.getMessage());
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

        if ("add_department".equals(action)) {
            String name = request.getParameter("departmentName");
            String code = request.getParameter("departmentCode");
            String description = request.getParameter("description");
            String passCode = request.getParameter("passCode");

            try {
                Department dept = new Department();
                dept.setDepartmentName(name);
                dept.setDepartmentCode(code);
                dept.setDescription(description);
                dept.setPassCode(passCode);

                boolean success = departmentDAO.addDepartment(dept);

                if (success) {
                    response.sendRedirect("departments");
                } else {
                    request.setAttribute("errorMessage", "Failed to add department");
                    doGet(request, response);
                }

            } catch (SQLException e) {
                e.printStackTrace();
                request.setAttribute("errorMessage", "Error adding department: " + e.getMessage());
                doGet(request, response);
            }
        } else {
            response.sendRedirect("departments");
        }
    }
}
