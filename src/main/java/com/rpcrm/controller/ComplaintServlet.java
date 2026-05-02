package com.rpcrm.controller;

import com.rpcrm.dao.ComplaintDAO;
import com.rpcrm.dao.StudentDAO;
import com.rpcrm.model.Complaint;
import com.rpcrm.model.Student;

import javax.servlet.ServletException;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.List;

/**
 * ComplaintServlet - Handles student support/complaint operations
 */
public class ComplaintServlet extends HttpServlet {

    private ComplaintDAO complaintDAO;
    private StudentDAO studentDAO;

    @Override
    public void init() throws ServletException {
        complaintDAO = new ComplaintDAO();
        studentDAO = new StudentDAO();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("userId") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        String action = request.getParameter("action");
        if (action == null) action = "list";

        switch (action) {
            case "list":
                listComplaints(request, response);
                break;
            case "add":
                showAddForm(request, response);
                break;
            case "edit":
                showEditForm(request, response);
                break;
            case "view":
                viewComplaint(request, response);
                break;
            default:
                listComplaints(request, response);
                break;
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("userId") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        String action = request.getParameter("action");
        if (action == null) {
            response.sendRedirect("complaints");
            return;
        }

        switch (action) {
            case "add":
                addComplaint(request, response);
                break;
            case "update":
                updateComplaint(request, response);
                break;
            case "delete":
                deleteComplaint(request, response);
                break;
            default:
                response.sendRedirect("complaints");
                break;
        }
    }

    private void listComplaints(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String statusFilter = request.getParameter("status");
        List<Complaint> complaints;

        if (statusFilter != null && !statusFilter.isEmpty()) {
            complaints = complaintDAO.getComplaintsByStatus(statusFilter);
        } else {
            complaints = complaintDAO.getAllComplaints();
        }

        request.setAttribute("complaints", complaints);
        request.setAttribute("statusFilter", statusFilter);
        request.getRequestDispatcher("complaints/complaint-list.jsp").forward(request, response);
    }

    private void showAddForm(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        List<Student> students = studentDAO.getAllStudents();
        request.setAttribute("students", students);
        request.getRequestDispatcher("complaints/add-complaint.jsp").forward(request, response);
    }

    private void showEditForm(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        int complaintId = Integer.parseInt(request.getParameter("id"));
        Complaint complaint = complaintDAO.getComplaintById(complaintId);

        if (complaint != null) {
            request.setAttribute("complaint", complaint);
            request.getRequestDispatcher("complaints/edit-complaint.jsp").forward(request, response);
        } else {
            request.setAttribute("errorMessage", "Complaint not found");
            listComplaints(request, response);
        }
    }

    private void viewComplaint(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        int complaintId = Integer.parseInt(request.getParameter("id"));
        Complaint complaint = complaintDAO.getComplaintById(complaintId);

        if (complaint != null) {
            request.setAttribute("complaint", complaint);
            request.getRequestDispatcher("complaints/view-complaint.jsp").forward(request, response);
        } else {
            request.setAttribute("errorMessage", "Complaint not found");
            listComplaints(request, response);
        }
    }

    private void addComplaint(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            int studentId = Integer.parseInt(request.getParameter("studentId"));
            String category = request.getParameter("category");
            String subject = request.getParameter("subject").trim();
            String description = request.getParameter("description").trim();
            String priority = request.getParameter("priority");

            Complaint complaint = new Complaint(studentId, category, subject, description);
            complaint.setPriority(priority);

            boolean success = complaintDAO.addComplaint(complaint);

            if (success) {
                response.sendRedirect("complaints");
            } else {
                request.setAttribute("errorMessage", "Failed to submit complaint");
                showAddForm(request, response);
            }

        } catch (Exception e) {
            request.setAttribute("errorMessage", "Error: " + e.getMessage());
            showAddForm(request, response);
        }
    }

    private void updateComplaint(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            int complaintId = Integer.parseInt(request.getParameter("complaintId"));
            Complaint complaint = complaintDAO.getComplaintById(complaintId);

            if (complaint == null) {
                response.sendRedirect("complaints");
                return;
            }

            complaint.setCategory(request.getParameter("category"));
            complaint.setSubject(request.getParameter("subject").trim());
            complaint.setDescription(request.getParameter("description").trim());
            complaint.setPriority(request.getParameter("priority"));
            complaint.setStatus(request.getParameter("status"));

            String resolution = request.getParameter("resolution");
            if (resolution != null && !resolution.trim().isEmpty()) {
                complaint.setResolution(resolution.trim());
            }

            boolean success = complaintDAO.updateComplaint(complaint);

            if (success) {
                response.sendRedirect("complaints");
            } else {
                request.setAttribute("errorMessage", "Failed to update complaint");
                request.setAttribute("complaint", complaint);
                request.getRequestDispatcher("complaints/edit-complaint.jsp").forward(request, response);
            }

        } catch (Exception e) {
            request.setAttribute("errorMessage", "Error: " + e.getMessage());
            request.getRequestDispatcher("complaints/edit-complaint.jsp").forward(request, response);
        }
    }

    private void deleteComplaint(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        int complaintId = Integer.parseInt(request.getParameter("id"));
        complaintDAO.deleteComplaint(complaintId);
        response.sendRedirect("complaints");
    }
}
