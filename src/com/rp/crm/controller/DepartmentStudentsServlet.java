package com.rp.crm.controller;

import com.rp.crm.dao.DepartmentDAO;
import com.rp.crm.dao.StudentDAO;
import com.rp.crm.model.Department;
import com.rp.crm.model.Student;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.sql.SQLException;
import java.util.List;

/**
 * Servlet for displaying department-specific students
 * Requires department authentication
 */
@WebServlet("/department-students")
public class DepartmentStudentsServlet extends HttpServlet {

    private StudentDAO studentDAO;
    private DepartmentDAO departmentDAO;

    @Override
    public void init() throws ServletException {
        studentDAO = new StudentDAO();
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

        // Get department ID from parameter
        String deptIdParam = request.getParameter("deptId");

        if (deptIdParam == null || deptIdParam.isEmpty()) {
            response.sendRedirect("departments");
            return;
        }

        try {
            int departmentId = Integer.parseInt(deptIdParam);

            // Check if user is authenticated for this department
            Integer currentDeptId = (Integer) session.getAttribute("currentDepartmentId");
            if (currentDeptId == null || currentDeptId != departmentId) {
                // Not authenticated for this department, redirect to auth page
                response.sendRedirect("department-auth?deptId=" + departmentId);
                return;
            }

            Department department = departmentDAO.getDepartmentById(departmentId);

            if (department == null) {
                request.setAttribute("errorMessage", "Department not found");
                request.getRequestDispatcher("error-404.jsp").forward(request, response);
                return;
            }

            // Get students for this department
            List<Student> students = studentDAO.getStudentsByDepartment(departmentId);

            request.setAttribute("department", department);
            request.setAttribute("students", students);
            request.setAttribute("totalStudents", students.size());

            // Forward to department students JSP
            request.getRequestDispatcher("departments/students.jsp").forward(request, response);

        } catch (NumberFormatException e) {
            response.sendRedirect("departments");
        } catch (SQLException e) {
            e.printStackTrace();
            request.setAttribute("errorMessage", "Error loading students: " + e.getMessage());
            request.getRequestDispatcher("error-500.jsp").forward(request, response);
        }
    }
}
