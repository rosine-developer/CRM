package com.rpcrm.controller;

import com.rpcrm.dao.CommunicationDAO;
import com.rpcrm.model.Communication;

import javax.servlet.ServletException;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.List;

/**
 * CommunicationServlet - Handles communication/notification operations
 */
public class CommunicationServlet extends HttpServlet {

    private CommunicationDAO communicationDAO;

    @Override
    public void init() throws ServletException {
        communicationDAO = new CommunicationDAO();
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
                listCommunications(request, response);
                break;
            case "add":
                request.getRequestDispatcher("communications/add-communication.jsp").forward(request, response);
                break;
            case "view":
                viewCommunication(request, response);
                break;
            default:
                listCommunications(request, response);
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
            response.sendRedirect("communications");
            return;
        }

        switch (action) {
            case "add":
                addCommunication(request, response, session);
                break;
            case "delete":
                deleteCommunication(request, response);
                break;
            default:
                response.sendRedirect("communications");
                break;
        }
    }

    private void listCommunications(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String typeFilter = request.getParameter("type");
        List<Communication> communications;

        if (typeFilter != null && !typeFilter.isEmpty()) {
            communications = communicationDAO.getCommunicationsByType(typeFilter);
        } else {
            communications = communicationDAO.getAllCommunications();
        }

        request.setAttribute("communications", communications);
        request.setAttribute("typeFilter", typeFilter);
        request.getRequestDispatcher("communications/communication-list.jsp").forward(request, response);
    }

    private void viewCommunication(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        int commId = Integer.parseInt(request.getParameter("id"));
        Communication comm = communicationDAO.getCommunicationById(commId);

        if (comm != null) {
            request.setAttribute("communication", comm);
            request.getRequestDispatcher("communications/view-communication.jsp").forward(request, response);
        } else {
            request.setAttribute("errorMessage", "Communication not found");
            listCommunications(request, response);
        }
    }

    private void addCommunication(HttpServletRequest request, HttpServletResponse response, HttpSession session)
            throws ServletException, IOException {
        try {
            String subject = request.getParameter("subject").trim();
            String message = request.getParameter("message").trim();
            String commType = request.getParameter("commType");
            String targetAudience = request.getParameter("targetAudience");

            Communication comm = new Communication(subject, message, commType, targetAudience);
            comm.setSentBy((Integer) session.getAttribute("userId"));

            boolean success = communicationDAO.addCommunication(comm);

            if (success) {
                response.sendRedirect("communications");
            } else {
                request.setAttribute("errorMessage", "Failed to send communication");
                request.getRequestDispatcher("communications/add-communication.jsp").forward(request, response);
            }

        } catch (Exception e) {
            request.setAttribute("errorMessage", "Error: " + e.getMessage());
            request.getRequestDispatcher("communications/add-communication.jsp").forward(request, response);
        }
    }

    private void deleteCommunication(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        int commId = Integer.parseInt(request.getParameter("id"));
        communicationDAO.deleteCommunication(commId);
        response.sendRedirect("communications");
    }
}
