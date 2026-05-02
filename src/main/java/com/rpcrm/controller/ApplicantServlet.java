package com.rpcrm.controller;

import com.rpcrm.dao.ApplicantDAO;
import com.rpcrm.model.Applicant;

import javax.servlet.ServletException;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.Date;
import java.util.List;

/**
 * ApplicantServlet - Handles all applicant CRUD operations and workflow
 */

public class ApplicantServlet extends HttpServlet {

    private ApplicantDAO applicantDAO;

    @Override
    public void init() throws ServletException {
        applicantDAO = new ApplicantDAO();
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

        String action = request.getParameter("action");

        if (action == null) {
            action = "list";
        }

        switch (action) {
            case "list":
                listApplicants(request, response);
                break;
            case "add":
                showAddForm(request, response);
                break;
            case "edit":
                showEditForm(request, response);
                break;
            case "pending":
                listPendingApplicants(request, response);
                break;
            default:
                listApplicants(request, response);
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
            response.sendRedirect(request.getContextPath() + "/applicants");
            return;
        }

        switch (action) {
            case "add":
                addApplicant(request, response);
                break;
            case "update":
                updateApplicant(request, response);
                break;
            case "delete":
                deleteApplicant(request, response);
                break;
            case "approve":
                approveApplicant(request, response, session);
                break;
            case "reject":
                rejectApplicant(request, response, session);
                break;
            default:
                response.sendRedirect(request.getContextPath() + "/applicants");
                break;
        }
    }

    private void listApplicants(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String statusFilter = request.getParameter("status");
        List<Applicant> applicants;

        if (statusFilter != null && !statusFilter.isEmpty()) {
            applicants = applicantDAO.getApplicantsByStatus(statusFilter);
        } else {
            applicants = applicantDAO.getAllApplicants();
        }

        request.setAttribute("applicants", applicants);
        request.setAttribute("statusFilter", statusFilter);
        request.getRequestDispatcher("applicants/applicant-list.jsp").forward(request, response);
    }

    private void listPendingApplicants(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        List<Applicant> applicants = applicantDAO.getPendingApplicants();
        request.setAttribute("applicants", applicants);
        request.setAttribute("statusFilter", "Pending");
        request.getRequestDispatcher("applicants/applicant-list.jsp").forward(request, response);
    }

    private void showAddForm(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.getRequestDispatcher("applicants/add-applicant.jsp").forward(request, response);
    }

    private void showEditForm(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        int applicantId = Integer.parseInt(request.getParameter("id"));
        Applicant applicant = applicantDAO.getApplicantById(applicantId);

        if (applicant != null) {
            request.setAttribute("applicant", applicant);
            request.getRequestDispatcher("applicants/edit-applicant.jsp").forward(request, response);
        } else {
            request.setAttribute("errorMessage", "Applicant not found");
            listApplicants(request, response);
        }
    }

    private void addApplicant(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {
            // Get form parameters
            String name = request.getParameter("name").trim();
            String email = request.getParameter("email").trim();
            String phone = request.getParameter("phone").trim();
            String program = request.getParameter("program").trim();
            Date applicationDate = Date.valueOf(request.getParameter("applicationDate"));

            // Create applicant object
            Applicant applicant = new Applicant(name, email, phone, program, applicationDate);

            // Validate email
            if (!applicant.isValidEmail()) {
                request.setAttribute("errorMessage", "Invalid email format");
                request.getRequestDispatcher("applicants/add-applicant.jsp").forward(request, response);
                return;
            }

            // Add applicant
            boolean success = applicantDAO.addApplicant(applicant);

            if (success) {
                response.sendRedirect(request.getContextPath() + "/applicants");
            } else {
                request.setAttribute("errorMessage", "Failed to add applicant. Email may already exist.");
                request.getRequestDispatcher("applicants/add-applicant.jsp").forward(request, response);
            }

        } catch (Exception e) {
            request.setAttribute("errorMessage", "Error: " + e.getMessage());
            request.getRequestDispatcher("applicants/add-applicant.jsp").forward(request, response);
        }
    }

    private void updateApplicant(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {
            // Get form parameters
            int applicantId = Integer.parseInt(request.getParameter("applicantId"));
            String name = request.getParameter("name").trim();
            String email = request.getParameter("email").trim();
            String phone = request.getParameter("phone").trim();
            String program = request.getParameter("program").trim();
            Date applicationDate = Date.valueOf(request.getParameter("applicationDate"));
            String status = request.getParameter("status");

            // Create applicant object
            Applicant applicant = new Applicant(name, email, phone, program, applicationDate);
            applicant.setApplicantId(applicantId);
            applicant.setStatus(status);

            // Validate
            if (!applicant.isValidEmail()) {
                request.setAttribute("errorMessage", "Invalid email format");
                request.setAttribute("applicant", applicant);
                request.getRequestDispatcher("applicants/edit-applicant.jsp").forward(request, response);
                return;
            }

            // Update applicant
            boolean success = applicantDAO.updateApplicant(applicant);

            if (success) {
                response.sendRedirect(request.getContextPath() + "/applicants");
            } else {
                request.setAttribute("errorMessage", "Failed to update applicant");
                request.setAttribute("applicant", applicant);
                request.getRequestDispatcher("applicants/edit-applicant.jsp").forward(request, response);
            }

        } catch (Exception e) {
            request.setAttribute("errorMessage", "Error: " + e.getMessage());
            request.getRequestDispatcher("applicants/edit-applicant.jsp").forward(request, response);
        }
    }

    private void deleteApplicant(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int applicantId = Integer.parseInt(request.getParameter("id"));
        boolean success = applicantDAO.deleteApplicant(applicantId);

        if (success) {
            request.setAttribute("successMessage", "Applicant deleted successfully");
        } else {
            request.setAttribute("errorMessage", "Failed to delete applicant");
        }

        response.sendRedirect("applicants");
    }

    private void approveApplicant(HttpServletRequest request, HttpServletResponse response, HttpSession session)
            throws ServletException, IOException {

        int applicantId = Integer.parseInt(request.getParameter("id"));
        int userId = (Integer) session.getAttribute("userId");

        boolean success = applicantDAO.approveApplicant(applicantId, userId);

        if (success) {
            request.setAttribute("successMessage", "Applicant approved successfully");
        } else {
            request.setAttribute("errorMessage", "Failed to approve applicant");
        }

        response.sendRedirect("applicants");
    }

    private void rejectApplicant(HttpServletRequest request, HttpServletResponse response, HttpSession session)
            throws ServletException, IOException {

        int applicantId = Integer.parseInt(request.getParameter("id"));
        int userId = (Integer) session.getAttribute("userId");

        boolean success = applicantDAO.rejectApplicant(applicantId, userId);

        if (success) {
            request.setAttribute("successMessage", "Applicant rejected");
        } else {
            request.setAttribute("errorMessage", "Failed to reject applicant");
        }

        response.sendRedirect("applicants");
    }
}
