package com.rpcrm.controller;

import com.rpcrm.dao.AttendanceDAO;
import com.rpcrm.dao.CourseDAO;
import com.rpcrm.dao.StudentDAO;
import com.rpcrm.model.Attendance;
import com.rpcrm.model.Course;
import com.rpcrm.model.Student;

import javax.servlet.ServletException;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.Date;
import java.util.List;

/**
 * AttendanceServlet - Handles attendance tracking operations
 */
public class AttendanceServlet extends HttpServlet {

    private AttendanceDAO attendanceDAO;
    private CourseDAO courseDAO;
    private StudentDAO studentDAO;

    @Override
    public void init() throws ServletException {
        attendanceDAO = new AttendanceDAO();
        courseDAO = new CourseDAO();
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
                listAttendance(request, response);
                break;
            case "add":
                showAddForm(request, response);
                break;
            default:
                listAttendance(request, response);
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
            response.sendRedirect("attendance");
            return;
        }

        switch (action) {
            case "add":
                addAttendance(request, response, session);
                break;
            case "delete":
                deleteAttendance(request, response);
                break;
            default:
                response.sendRedirect("attendance");
                break;
        }
    }

    private void listAttendance(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String courseIdStr = request.getParameter("courseId");
        String studentIdStr = request.getParameter("studentId");
        List<Attendance> attendanceList;

        if (courseIdStr != null && !courseIdStr.isEmpty()) {
            attendanceList = attendanceDAO.getAttendanceByCourse(Integer.parseInt(courseIdStr));
        } else if (studentIdStr != null && !studentIdStr.isEmpty()) {
            attendanceList = attendanceDAO.getAttendanceByStudent(Integer.parseInt(studentIdStr));
        } else {
            attendanceList = attendanceDAO.getAllAttendance();
        }

        List<Course> courses = courseDAO.getAllCourses();
        request.setAttribute("attendanceList", attendanceList);
        request.setAttribute("courses", courses);
        request.setAttribute("courseIdFilter", courseIdStr);
        request.getRequestDispatcher("attendance/attendance-list.jsp").forward(request, response);
    }

    private void showAddForm(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        List<Course> courses = courseDAO.getAllCourses();
        List<Student> students = studentDAO.getAllStudents();
        request.setAttribute("courses", courses);
        request.setAttribute("students", students);
        request.getRequestDispatcher("attendance/add-attendance.jsp").forward(request, response);
    }

    private void addAttendance(HttpServletRequest request, HttpServletResponse response, HttpSession session)
            throws ServletException, IOException {
        try {
            int studentId = Integer.parseInt(request.getParameter("studentId"));
            int courseId = Integer.parseInt(request.getParameter("courseId"));
            Date attendanceDate = Date.valueOf(request.getParameter("attendanceDate"));
            String status = request.getParameter("status");
            String remarks = request.getParameter("remarks");

            Attendance attendance = new Attendance(studentId, courseId, attendanceDate, status);
            attendance.setRemarks(remarks != null ? remarks.trim() : null);
            attendance.setRecordedBy((Integer) session.getAttribute("userId"));

            boolean success = attendanceDAO.addAttendance(attendance);

            if (success) {
                response.sendRedirect("attendance");
            } else {
                request.setAttribute("errorMessage", "Failed to record attendance");
                showAddForm(request, response);
            }

        } catch (Exception e) {
            request.setAttribute("errorMessage", "Error: " + e.getMessage());
            showAddForm(request, response);
        }
    }

    private void deleteAttendance(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        int attendanceId = Integer.parseInt(request.getParameter("id"));
        attendanceDAO.deleteAttendance(attendanceId);
        response.sendRedirect("attendance");
    }
}
