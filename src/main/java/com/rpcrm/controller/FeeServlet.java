package com.rpcrm.controller;

import com.rpcrm.dao.FeeDAO;
import com.rpcrm.dao.StudentDAO;
import com.rpcrm.model.Fee;
import com.rpcrm.model.Student;

import javax.servlet.ServletException;
import javax.servlet.http.*;
import java.io.IOException;
import java.math.BigDecimal;
import java.sql.Date;
import java.util.List;

/**
 * FeeServlet - Handles fee management operations
 */
public class FeeServlet extends HttpServlet {

    private FeeDAO feeDAO;
    private StudentDAO studentDAO;

    @Override
    public void init() throws ServletException {
        feeDAO = new FeeDAO();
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
                listFees(request, response);
                break;
            case "add":
                showAddForm(request, response);
                break;
            case "edit":
                showEditForm(request, response);
                break;
            case "pay":
                showPayForm(request, response);
                break;
            default:
                listFees(request, response);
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
            response.sendRedirect("fees");
            return;
        }

        switch (action) {
            case "add":
                addFee(request, response, session);
                break;
            case "update":
                updateFee(request, response);
                break;
            case "pay":
                recordPayment(request, response);
                break;
            case "delete":
                deleteFee(request, response);
                break;
            default:
                response.sendRedirect("fees");
                break;
        }
    }

    private void listFees(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String statusFilter = request.getParameter("status");
        String studentIdStr = request.getParameter("studentId");
        List<Fee> fees;

        if (statusFilter != null && !statusFilter.isEmpty()) {
            fees = feeDAO.getFeesByStatus(statusFilter);
        } else if (studentIdStr != null && !studentIdStr.isEmpty()) {
            fees = feeDAO.getFeesByStudent(Integer.parseInt(studentIdStr));
        } else {
            fees = feeDAO.getAllFees();
        }

        request.setAttribute("fees", fees);
        request.setAttribute("statusFilter", statusFilter);
        request.setAttribute("unpaidCount", feeDAO.getUnpaidFeesCount());
        request.setAttribute("totalOutstanding", feeDAO.getTotalOutstanding());
        request.getRequestDispatcher("fees/fee-list.jsp").forward(request, response);
    }

    private void showAddForm(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        List<Student> students = studentDAO.getAllStudents();
        request.setAttribute("students", students);
        request.getRequestDispatcher("fees/add-fee.jsp").forward(request, response);
    }

    private void showEditForm(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        int feeId = Integer.parseInt(request.getParameter("id"));
        Fee fee = feeDAO.getFeeById(feeId);

        if (fee != null) {
            request.setAttribute("fee", fee);
            request.getRequestDispatcher("fees/edit-fee.jsp").forward(request, response);
        } else {
            request.setAttribute("errorMessage", "Fee record not found");
            listFees(request, response);
        }
    }

    private void showPayForm(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        int feeId = Integer.parseInt(request.getParameter("id"));
        Fee fee = feeDAO.getFeeById(feeId);

        if (fee != null) {
            request.setAttribute("fee", fee);
            request.getRequestDispatcher("fees/pay-fee.jsp").forward(request, response);
        } else {
            request.setAttribute("errorMessage", "Fee record not found");
            listFees(request, response);
        }
    }

    private void addFee(HttpServletRequest request, HttpServletResponse response, HttpSession session)
            throws ServletException, IOException {
        try {
            int studentId = Integer.parseInt(request.getParameter("studentId"));
            String feeType = request.getParameter("feeType");
            BigDecimal amount = new BigDecimal(request.getParameter("amount"));
            Date dueDate = Date.valueOf(request.getParameter("dueDate"));
            String academicYear = request.getParameter("academicYear").trim();
            String semester = request.getParameter("semester");
            String remarks = request.getParameter("remarks");

            Fee fee = new Fee(studentId, feeType, amount, dueDate, academicYear, semester);
            fee.setRemarks(remarks != null ? remarks.trim() : null);
            fee.setCreatedBy((Integer) session.getAttribute("userId"));

            boolean success = feeDAO.addFee(fee);

            if (success) {
                response.sendRedirect("fees");
            } else {
                request.setAttribute("errorMessage", "Failed to add fee record");
                showAddForm(request, response);
            }

        } catch (Exception e) {
            request.setAttribute("errorMessage", "Error: " + e.getMessage());
            showAddForm(request, response);
        }
    }

    private void updateFee(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            int feeId = Integer.parseInt(request.getParameter("feeId"));
            Fee fee = feeDAO.getFeeById(feeId);

            if (fee == null) {
                response.sendRedirect("fees");
                return;
            }

            fee.setFeeType(request.getParameter("feeType"));
            fee.setAmount(new BigDecimal(request.getParameter("amount")));
            fee.setDueDate(Date.valueOf(request.getParameter("dueDate")));

            String paidAmountStr = request.getParameter("paidAmount");
            if (paidAmountStr != null && !paidAmountStr.isEmpty()) {
                fee.setPaidAmount(new BigDecimal(paidAmountStr));
            }

            String paymentDateStr = request.getParameter("paymentDate");
            if (paymentDateStr != null && !paymentDateStr.isEmpty()) {
                fee.setPaymentDate(Date.valueOf(paymentDateStr));
            }

            fee.setPaymentStatus(request.getParameter("paymentStatus"));
            fee.setAcademicYear(request.getParameter("academicYear").trim());
            fee.setSemester(request.getParameter("semester"));

            String remarks = request.getParameter("remarks");
            fee.setRemarks(remarks != null ? remarks.trim() : null);

            boolean success = feeDAO.updateFee(fee);

            if (success) {
                response.sendRedirect("fees");
            } else {
                request.setAttribute("errorMessage", "Failed to update fee");
                request.setAttribute("fee", fee);
                request.getRequestDispatcher("fees/edit-fee.jsp").forward(request, response);
            }

        } catch (Exception e) {
            request.setAttribute("errorMessage", "Error: " + e.getMessage());
            request.getRequestDispatcher("fees/edit-fee.jsp").forward(request, response);
        }
    }

    private void recordPayment(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            int feeId = Integer.parseInt(request.getParameter("feeId"));
            BigDecimal paymentAmount = new BigDecimal(request.getParameter("paymentAmount"));

            boolean success = feeDAO.recordPayment(feeId, paymentAmount);

            if (success) {
                response.sendRedirect("fees");
            } else {
                request.setAttribute("errorMessage", "Failed to record payment");
                showPayForm(request, response);
            }

        } catch (Exception e) {
            request.setAttribute("errorMessage", "Error: " + e.getMessage());
            response.sendRedirect("fees");
        }
    }

    private void deleteFee(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        int feeId = Integer.parseInt(request.getParameter("id"));
        feeDAO.deleteFee(feeId);
        response.sendRedirect("fees");
    }
}
