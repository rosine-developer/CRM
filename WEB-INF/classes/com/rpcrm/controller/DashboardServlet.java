package com.rpcrm.controller;

import com.rpcrm.dao.StudentDAO;
import com.rpcrm.dao.ApplicantDAO;
import com.rpcrm.dao.AlumniDAO;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

/**
 * DashboardServlet - Main dashboard controller
 */
@WebServlet("/dashboard")
public class DashboardServlet extends HttpServlet {

    private StudentDAO studentDAO;
    private ApplicantDAO applicantDAO;
    private AlumniDAO alumniDAO;

    @Override
    public void init() throws ServletException {
        studentDAO = new StudentDAO();
        applicantDAO = new ApplicantDAO();
        alumniDAO = new AlumniDAO();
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

        // Get summary statistics
        int totalStudents = studentDAO.getTotalStudentCount();
        int pendingApplicants = applicantDAO.getPendingApplicantCount();
        int totalAlumni = alumniDAO.getTotalAlumniCount();

        // Set attributes for JSP
        request.setAttribute("totalStudents", totalStudents);
        request.setAttribute("pendingApplicants", pendingApplicants);
        request.setAttribute("totalAlumni", totalAlumni);

        // Forward to dashboard page
        request.getRequestDispatcher("dashboard.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }
}
