package com.rpcrm.controller;

import com.rpcrm.dao.StudentDAO;
import com.rpcrm.dao.ApplicantDAO;
import com.rpcrm.dao.AlumniDAO;
import com.rpcrm.dao.DepartmentDAO;
import com.rpcrm.dao.CourseDAO;
import com.rpcrm.dao.ComplaintDAO;
import com.rpcrm.dao.FeeDAO;

import javax.servlet.ServletException;
import javax.servlet.http.*;
import java.io.IOException;

/**
 * DashboardServlet - Main dashboard controller
 */

public class DashboardServlet extends HttpServlet {

    private StudentDAO studentDAO;
    private ApplicantDAO applicantDAO;
    private AlumniDAO alumniDAO;
    private DepartmentDAO departmentDAO;
    private CourseDAO courseDAO;
    private ComplaintDAO complaintDAO;
    private FeeDAO feeDAO;

    @Override
    public void init() throws ServletException {
        studentDAO = new StudentDAO();
        applicantDAO = new ApplicantDAO();
        alumniDAO = new AlumniDAO();
        departmentDAO = new DepartmentDAO();
        courseDAO = new CourseDAO();
        complaintDAO = new ComplaintDAO();
        feeDAO = new FeeDAO();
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

        // Get department count for Staff users
        int totalDepartments = 0;
        try {
            totalDepartments = departmentDAO.getAllDepartments().size();
        } catch (Exception e) {
            e.printStackTrace();
        }

        // Get new feature counts
        int totalCourses = 0;
        int openComplaints = 0;
        int unpaidFees = 0;
        try {
            totalCourses = courseDAO.getTotalCourseCount();
            openComplaints = complaintDAO.getOpenComplaintsCount();
            unpaidFees = feeDAO.getUnpaidFeesCount();
        } catch (Exception e) {
            e.printStackTrace();
        }

        // Set attributes for JSP
        request.setAttribute("totalStudents", totalStudents);
        request.setAttribute("pendingApplicants", pendingApplicants);
        request.setAttribute("totalAlumni", totalAlumni);
        request.setAttribute("totalDepartments", totalDepartments);
        request.setAttribute("totalCourses", totalCourses);
        request.setAttribute("openComplaints", openComplaints);
        request.setAttribute("unpaidFees", unpaidFees);

        // Forward to dashboard page
        request.getRequestDispatcher("dashboard.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }
}
