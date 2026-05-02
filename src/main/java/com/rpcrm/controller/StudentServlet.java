package com.rpcrm.controller;

import com.rpcrm.dao.StudentDAO;
import com.rpcrm.model.Student;

import javax.servlet.ServletException;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.Date;
import java.util.List;

/**
 * StudentServlet - Handles all student CRUD operations
 */

public class StudentServlet extends HttpServlet {

    private StudentDAO studentDAO;

    @Override
    public void init() throws ServletException {
        studentDAO = new StudentDAO();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Check if user is logged in
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("userId") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        // Restrict Staff from accessing global student list
        String userRole = (String) session.getAttribute("userRole");
        if ("Staff".equals(userRole)) {
            response.sendRedirect("departments");
            return;
        }

        String action = request.getParameter("action");

        if (action == null) {
            action = "list";
        }

        switch (action) {
            case "list":
                listStudents(request, response);
                break;
            case "add":
                showAddForm(request, response);
                break;
            case "edit":
                showEditForm(request, response);
                break;
            case "search":
                searchStudents(request, response);
                break;
            case "dashboard":
                showDashboard(request, response);
                break;
            case "portal":
                showPortal(request, response);
                break;
            default:
                listStudents(request, response);
                break;
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Check if user is logged in
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("userId") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        String action = request.getParameter("action");

        if (action == null) {
            response.sendRedirect("students");
            return;
        }

        switch (action) {
            case "add":
                addStudent(request, response, session);
                break;
            case "update":
                updateStudent(request, response);
                break;
            case "delete":
                deleteStudent(request, response);
                break;
            default:
                response.sendRedirect("students");
                break;
        }
    }

    private void listStudents(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        List<Student> students = studentDAO.getAllStudents();
        request.setAttribute("students", students);
        request.getRequestDispatcher("students/student-list.jsp").forward(request, response);
    }

    private void showAddForm(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.getRequestDispatcher("students/add-student.jsp").forward(request, response);
    }

    private void showEditForm(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        int studentId = Integer.parseInt(request.getParameter("id"));
        Student student = studentDAO.getStudentById(studentId);

        if (student != null) {
            request.setAttribute("student", student);
            request.getRequestDispatcher("students/edit-student.jsp").forward(request, response);
        } else {
            request.setAttribute("errorMessage", "Student not found");
            listStudents(request, response);
        }
    }

    private void addStudent(HttpServletRequest request, HttpServletResponse response, HttpSession session)
            throws ServletException, IOException {

        try {
            // Get form parameters
            String name = request.getParameter("name").trim();
            String email = request.getParameter("email").trim();
            String phone = request.getParameter("phone");
            if (phone != null) {
                phone = phone.trim();
            } else {
                phone = "";
            }
            String program = request.getParameter("program").trim();
            int year = Integer.parseInt(request.getParameter("year"));
            Date enrollmentDate = Date.valueOf(request.getParameter("enrollmentDate"));

            // Create student object
            Student student = new Student(name, email, phone, program, year, enrollmentDate);
            student.setCreatedBy((Integer) session.getAttribute("userId"));

            // Validate email
            if (!student.isValidEmail()) {
                request.setAttribute("errorMessage", "Invalid email format");
                request.getRequestDispatcher("students/add-student.jsp").forward(request, response);
                return;
            }

            // Validate year
            if (!student.isValidYear()) {
                request.setAttribute("errorMessage", "Year must be between 1 and 4");
                request.getRequestDispatcher("students/add-student.jsp").forward(request, response);
                return;
            }

            // Add student
            boolean success = studentDAO.addStudent(student);

            if (success) {
                request.setAttribute("successMessage", "Student added successfully");
                response.sendRedirect("students");
            } else {
                request.setAttribute("errorMessage", "Failed to add student. Email may already exist.");
                request.getRequestDispatcher("students/add-student.jsp").forward(request, response);
            }

        } catch (Exception e) {
            request.setAttribute("errorMessage", "Error: " + e.getMessage());
            request.getRequestDispatcher("students/add-student.jsp").forward(request, response);
        }
    }

    private void updateStudent(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {
            // Get form parameters
            int studentId = Integer.parseInt(request.getParameter("studentId"));
            String name = request.getParameter("name").trim();
            String email = request.getParameter("email").trim();
            String phone = request.getParameter("phone");
            if (phone != null) {
                phone = phone.trim();
            } else {
                phone = "";
            }
            String program = request.getParameter("program").trim();
            int year = Integer.parseInt(request.getParameter("year"));
            Date enrollmentDate = Date.valueOf(request.getParameter("enrollmentDate"));
            String status = request.getParameter("status");

            // Create student object
            Student student = new Student(name, email, phone, program, year, enrollmentDate);
            student.setStudentId(studentId);
            student.setStatus(status);

            // Validate
            if (!student.isValidEmail() || !student.isValidYear()) {
                request.setAttribute("errorMessage", "Invalid input data");
                request.setAttribute("student", student);
                request.getRequestDispatcher("students/edit-student.jsp").forward(request, response);
                return;
            }

            // Update student
            boolean success = studentDAO.updateStudent(student);

            if (success) {
                response.sendRedirect("students");
            } else {
                request.setAttribute("errorMessage", "Failed to update student");
                request.setAttribute("student", student);
                request.getRequestDispatcher("students/edit-student.jsp").forward(request, response);
            }

        } catch (Exception e) {
            request.setAttribute("errorMessage", "Error: " + e.getMessage());
            request.getRequestDispatcher("students/edit-student.jsp").forward(request, response);
        }
    }

    private void deleteStudent(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int studentId = Integer.parseInt(request.getParameter("id"));
        boolean success = studentDAO.deleteStudent(studentId);

        if (success) {
            request.setAttribute("successMessage", "Student deleted successfully");
        } else {
            request.setAttribute("errorMessage", "Failed to delete student");
        }

        response.sendRedirect("students");
    }

    private void searchStudents(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String keyword = request.getParameter("keyword");
        List<Student> students = studentDAO.searchStudents(keyword);
        request.setAttribute("students", students);
        request.setAttribute("searchKeyword", keyword);
        request.getRequestDispatcher("students/student-list.jsp").forward(request, response);
    }

    private void showDashboard(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Get dashboard statistics
        int totalStudents = studentDAO.getTotalStudentCount();
        java.util.Map<Integer, Integer> yearCounts = studentDAO.getStudentCountByYear();
        java.util.Map<String, Integer> programCounts = studentDAO.getStudentCountByProgram();
        java.util.Map<String, Integer> statusCounts = studentDAO.getStudentCountByStatus();
        List<Student> recentStudents = studentDAO.getRecentlyEnrolledStudents(5);

        // Set attributes for JSP
        request.setAttribute("totalStudents", totalStudents);
        request.setAttribute("yearCounts", yearCounts);
        request.setAttribute("programCounts", programCounts);
        request.setAttribute("statusCounts", statusCounts);
        request.setAttribute("recentStudents", recentStudents);

        // Forward to dashboard JSP
        request.getRequestDispatcher("students/student-dashboard.jsp").forward(request, response);
    }

    private void showPortal(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        String role = (String) session.getAttribute("userRole");

        if (!"Student".equals(role)) {
            response.sendRedirect("students");
            return;
        }

        Integer studentId = (Integer) session.getAttribute("studentId");
        if (studentId == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        Student student = studentDAO.getStudentById(studentId);

        if (student != null) {
            request.setAttribute("student", student);
            request.getRequestDispatcher("students/student-portal.jsp").forward(request, response);
        } else {
            response.sendRedirect("login.jsp");
        }
    }
}
