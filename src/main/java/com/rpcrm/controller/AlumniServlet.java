package com.rpcrm.controller;

import com.rpcrm.dao.AlumniDAO;
import com.rpcrm.model.Alumni;

import javax.servlet.ServletException;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.List;

/**
 * AlumniServlet - Handles all alumni CRUD operations
 */
public class AlumniServlet extends HttpServlet {

    private AlumniDAO alumniDAO;

    @Override
    public void init() throws ServletException {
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

        String action = request.getParameter("action");

        if (action == null) {
            action = "list";
        }

        switch (action) {
            case "list":
                listAlumni(request, response);
                break;
            case "add":
                showAddForm(request, response);
                break;
            case "edit":
                showEditForm(request, response);
                break;
            default:
                listAlumni(request, response);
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
            response.sendRedirect("alumni");
            return;
        }

        switch (action) {
            case "add":
                addAlumni(request, response);
                break;
            case "update":
                updateAlumni(request, response);
                break;
            case "delete":
                deleteAlumni(request, response);
                break;
            default:
                response.sendRedirect(request.getContextPath() + "/alumni");
                break;
        }
    }

    private void listAlumni(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String yearFilter = request.getParameter("year");
        List<Alumni> alumniList;

        if (yearFilter != null && !yearFilter.isEmpty()) {
            int year = Integer.parseInt(yearFilter);
            alumniList = alumniDAO.getAlumniByYear(year);
        } else {
            alumniList = alumniDAO.getAllAlumni();
        }

        request.setAttribute("alumniList", alumniList);
        request.setAttribute("yearFilter", yearFilter);
        request.getRequestDispatcher("/alumni/alumni-list.jsp").forward(request, response);
    }

    private void showAddForm(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.getRequestDispatcher("/alumni/add-alumni.jsp").forward(request, response);
    }

    private void showEditForm(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String idParam = request.getParameter("id");
        if (idParam == null || idParam.isEmpty()) {
            response.sendRedirect("alumni");
            return;
        }

        try {
            int alumniId = Integer.parseInt(idParam);
            Alumni alumni = alumniDAO.getAlumniById(alumniId);

            if (alumni != null) {
                request.setAttribute("alumni", alumni);
                try {
                    request.getRequestDispatcher("/alumni/edit-alumni.jsp").forward(request, response);
                } catch (Exception fe) {
                    System.err.println("Forward error: " + fe.getMessage());
                    fe.printStackTrace();
                    throw fe;
                }
            } else {
                request.setAttribute("errorMessage", "Alumni not found");
                listAlumni(request, response);
            }
        } catch (Exception e) {
            System.err.println("Servlet error in showEditForm: " + e.getMessage());
            e.printStackTrace();
            throw new ServletException(e);
        }
    }

    private void addAlumni(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {
            // Get form parameters
            String name = request.getParameter("name").trim();
            String email = request.getParameter("email").trim();
            String phone = request.getParameter("phone").trim();
            String program = request.getParameter("program").trim();
            int graduationYear = Integer.parseInt(request.getParameter("graduationYear"));
            String jobStatus = request.getParameter("jobStatus");
            String currentEmployer = request.getParameter("currentEmployer");

            // Create alumni object
            Alumni alumni = new Alumni(name, email, phone, program, graduationYear);
            alumni.setJobStatus(jobStatus);
            alumni.setCurrentEmployer(currentEmployer != null ? currentEmployer.trim() : null);

            // Validate email
            if (!alumni.isValidEmail()) {
                request.setAttribute("errorMessage", "Invalid email format");
                request.getRequestDispatcher("alumni/add-alumni.jsp").forward(request, response);
                return;
            }

            // Add alumni
            boolean success = alumniDAO.addAlumni(alumni);

            if (success) {
                response.sendRedirect(request.getContextPath() + "/alumni");
            } else {
                request.setAttribute("errorMessage", "Failed to add alumni. Email may already exist.");
                request.getRequestDispatcher("alumni/add-alumni.jsp").forward(request, response);
            }

        } catch (Exception e) {
            request.setAttribute("errorMessage", "Error: " + e.getMessage());
            request.getRequestDispatcher("alumni/add-alumni.jsp").forward(request, response);
        }
    }

    private void updateAlumni(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {
            // Get form parameters
            int alumniId = Integer.parseInt(request.getParameter("alumniId"));
            String name = request.getParameter("name").trim();
            String email = request.getParameter("email").trim();
            String phone = request.getParameter("phone").trim();
            String program = request.getParameter("program").trim();
            int graduationYear = Integer.parseInt(request.getParameter("graduationYear"));
            String jobStatus = request.getParameter("jobStatus");
            String currentEmployer = request.getParameter("currentEmployer");

            // Create alumni object
            Alumni alumni = new Alumni(name, email, phone, program, graduationYear);
            alumni.setAlumniId(alumniId);
            alumni.setJobStatus(jobStatus);
            alumni.setCurrentEmployer(currentEmployer != null ? currentEmployer.trim() : null);

            // Validate
            if (!alumni.isValidEmail()) {
                request.setAttribute("errorMessage", "Invalid email format");
                request.setAttribute("alumni", alumni);
                request.getRequestDispatcher("alumni/edit-alumni.jsp").forward(request, response);
                return;
            }

            // Update alumni
            boolean success = alumniDAO.updateAlumni(alumni);

            if (success) {
                response.sendRedirect(request.getContextPath() + "/alumni");
            } else {
                request.setAttribute("errorMessage", "Failed to update alumni");
                request.setAttribute("alumni", alumni);
                request.getRequestDispatcher("alumni/edit-alumni.jsp").forward(request, response);
            }

        } catch (Exception e) {
            request.setAttribute("errorMessage", "Error: " + e.getMessage());
            request.getRequestDispatcher("alumni/edit-alumni.jsp").forward(request, response);
        }
    }

    private void deleteAlumni(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int alumniId = Integer.parseInt(request.getParameter("id"));
        boolean success = alumniDAO.deleteAlumni(alumniId);

        if (success) {
            request.setAttribute("successMessage", "Alumni deleted successfully");
        } else {
            request.setAttribute("errorMessage", "Failed to delete alumni");
        }

        response.sendRedirect("alumni");
    }
}
