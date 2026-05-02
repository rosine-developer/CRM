package com.rp.crm.controller;

import com.rp.crm.dao.DepartmentDAO;
import com.rp.crm.model.Department;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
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
@WebServlet("/departments")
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
}
