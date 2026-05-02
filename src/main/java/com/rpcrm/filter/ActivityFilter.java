package com.rpcrm.filter;

import com.rpcrm.dao.ActivityDAO;
import com.rpcrm.model.Activity;

import javax.servlet.*;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpSession;
import java.io.IOException;

public class ActivityFilter implements Filter {

    private ActivityDAO activityDAO;

    @Override
    public void init(FilterConfig filterConfig) throws ServletException {
        activityDAO = new ActivityDAO();
    }

    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
            throws IOException, ServletException {
            
        HttpServletRequest httpRequest = (HttpServletRequest) request;
        String method = httpRequest.getMethod();
        
        // Pass the request along the filter chain
        chain.doFilter(request, response);
        
        // Only log POST (modifications), ignore GET after it finishes
        if ("POST".equalsIgnoreCase(method)) {
            HttpSession session = httpRequest.getSession(false);
            if (session != null && session.getAttribute("userId") != null) {
                int userId = (Integer) session.getAttribute("userId");
                String username = (String) session.getAttribute("username");
                String action = httpRequest.getParameter("action");
                String uri = httpRequest.getRequestURI();
                
                if (action != null && !action.isEmpty()) {
                    String module = "System";
                    if (uri.contains("/students")) module = "Students";
                    else if (uri.contains("/applicants")) module = "Applicants";
                    else if (uri.contains("/alumni")) module = "Alumni";
                    else if (uri.contains("/users")) module = "Users";
                    else if (uri.contains("/departments")) module = "Departments";
                    else if (uri.contains("/department-students")) module = "Department Students";
                    
                    String details = "Module: " + module + " | Action: " + action;
                    Activity act = new Activity(userId, username, action.toUpperCase(), details);
                    activityDAO.addActivity(act);
                }
            }
        }
    }

    @Override
    public void destroy() {
    }
}
