package com.rpcrm.controller;

import com.rpcrm.dao.ActivityDAO;
import com.rpcrm.model.Activity;

import javax.servlet.ServletException;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.Date;
import java.time.LocalDate;
import java.util.List;

public class ReportServlet extends HttpServlet {

    private ActivityDAO activityDAO;

    @Override
    public void init() throws ServletException {
        activityDAO = new ActivityDAO();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
            
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("userId") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        String userRole = (String) session.getAttribute("userRole");
        if (!"Admin".equals(userRole) && !"Manager".equals(userRole)) {
            response.sendRedirect("dashboard");
            return;
        }

        String dateParam = request.getParameter("date");
        Date reportDate;
        if (dateParam != null && !dateParam.isEmpty()) {
            reportDate = Date.valueOf(dateParam);
        } else {
            reportDate = Date.valueOf(LocalDate.now());
        }

        List<Activity> dailyLogs = activityDAO.getDailyActivities(reportDate);
        
        request.setAttribute("reportDate", reportDate.toString());
        request.setAttribute("dailyLogs", dailyLogs);
        
        request.getRequestDispatcher("/reports/daily-report.jsp").forward(request, response);
    }
}
