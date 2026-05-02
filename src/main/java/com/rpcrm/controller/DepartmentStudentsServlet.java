package com.rpcrm.controller;

import com.rpcrm.dao.DepartmentDAO;
import com.rpcrm.dao.StudentDAO;
import com.rpcrm.model.Department;
import com.rpcrm.model.Student;

import javax.servlet.ServletException;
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

            // Check authentication
            Integer currentDeptId = (Integer) session.getAttribute("currentDepartmentId");
            if (currentDeptId == null || currentDeptId != departmentId) {
                response.sendRedirect("department-auth?deptId=" + departmentId);
                return;
            }

            if ("add_student".equals(action)) {
                String name = request.getParameter("name");
                String email = request.getParameter("email");
                String phone = request.getParameter("phone");
                String program = request.getParameter("program");
                int year = Integer.parseInt(request.getParameter("year"));

                Student student = new Student();
                student.setName(name);
                student.setEmail(email);
                student.setPhone(phone);
                student.setProgram(program);
                student.setYear(year);
                student.setEnrollmentDate(new java.sql.Date(System.currentTimeMillis()));
                student.setStatus("Active");
                student.setDepartmentId(departmentId);
                student.setCreatedBy((Integer) session.getAttribute("userId"));

                boolean success = studentDAO.addStudent(student);

                if (success) {
                    response.sendRedirect("department-students?deptId=" + departmentId);
                } else {
                    request.setAttribute("errorMessage", "Failed to add student. Email might already exist.");
                    doGet(request, response);
                }
            } else if ("enroll".equals(action)) {
                String studentIdParam = request.getParameter("studentId");
                if (studentIdParam != null && !studentIdParam.isEmpty()) {
                    int studentId = Integer.parseInt(studentIdParam);
                    Student student = studentDAO.getStudentById(studentId);
                    if (student != null) {
                        student.setStatus("Active");
                        studentDAO.updateStudent(student);
                    }
                }
                response.sendRedirect("department-students?deptId=" + departmentId);
            } else if ("reject".equals(action)) {
                String studentIdParam = request.getParameter("studentId");
                if (studentIdParam != null && !studentIdParam.isEmpty()) {
                    int studentId = Integer.parseInt(studentIdParam);
                    Student student = studentDAO.getStudentById(studentId);
                    if (student != null) {
                        student.setStatus("Rejected");
                        studentDAO.updateStudent(student);
                    }
                }
                response.sendRedirect("department-students?deptId=" + departmentId);
            } else {
                response.sendRedirect("department-students?deptId=" + departmentId);
            }

        } catch (NumberFormatException e) {
            response.sendRedirect("departments");
        }
    }
}
