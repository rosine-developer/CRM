package com.rpcrm.controller;

import com.rpcrm.dao.CourseDAO;
import com.rpcrm.dao.StudentDAO;
import com.rpcrm.model.Course;
import com.rpcrm.model.Student;

import javax.servlet.ServletException;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.List;

/**
 * CourseServlet - Handles course management and enrollment
 */
public class CourseServlet extends HttpServlet {

    private CourseDAO courseDAO;
    private StudentDAO studentDAO;

    @Override
    public void init() throws ServletException {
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
                listCourses(request, response);
                break;
            case "add":
                request.getRequestDispatcher("courses/add-course.jsp").forward(request, response);
                break;
            case "edit":
                showEditForm(request, response);
                break;
            case "enroll":
                showEnrollForm(request, response);
                break;
            default:
                listCourses(request, response);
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
            response.sendRedirect("courses");
            return;
        }

        switch (action) {
            case "add":
                addCourse(request, response);
                break;
            case "update":
                updateCourse(request, response);
                break;
            case "delete":
                deleteCourse(request, response);
                break;
            case "enroll":
                enrollStudent(request, response);
                break;
            case "drop":
                dropStudent(request, response);
                break;
            default:
                response.sendRedirect("courses");
                break;
        }
    }

    private void listCourses(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        List<Course> courses = courseDAO.getAllCourses();
        request.setAttribute("courses", courses);
        request.getRequestDispatcher("courses/course-list.jsp").forward(request, response);
    }

    private void showEditForm(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        int courseId = Integer.parseInt(request.getParameter("id"));
        Course course = courseDAO.getCourseById(courseId);

        if (course != null) {
            request.setAttribute("course", course);
            request.getRequestDispatcher("courses/edit-course.jsp").forward(request, response);
        } else {
            request.setAttribute("errorMessage", "Course not found");
            listCourses(request, response);
        }
    }

    private void showEnrollForm(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        List<Course> courses = courseDAO.getAllCourses();
        List<Student> students = studentDAO.getAllStudents();
        request.setAttribute("courses", courses);
        request.setAttribute("students", students);
        request.getRequestDispatcher("courses/enroll-student.jsp").forward(request, response);
    }

    private void addCourse(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            String courseCode = request.getParameter("courseCode").trim();
            String courseName = request.getParameter("courseName").trim();
            int credits = Integer.parseInt(request.getParameter("credits"));
            String semester = request.getParameter("semester");
            String academicYear = request.getParameter("academicYear").trim();
            String instructor = request.getParameter("instructor");
            String deptIdStr = request.getParameter("departmentId");
            String maxStudentsStr = request.getParameter("maxStudents");

            Course course = new Course(courseCode, courseName, credits, semester, academicYear);
            course.setInstructor(instructor != null ? instructor.trim() : null);
            if (deptIdStr != null && !deptIdStr.isEmpty()) {
                course.setDepartmentId(Integer.parseInt(deptIdStr));
            }
            if (maxStudentsStr != null && !maxStudentsStr.isEmpty()) {
                course.setMaxStudents(Integer.parseInt(maxStudentsStr));
            }

            boolean success = courseDAO.addCourse(course);

            if (success) {
                response.sendRedirect("courses");
            } else {
                request.setAttribute("errorMessage", "Failed to add course. Code may already exist.");
                request.getRequestDispatcher("courses/add-course.jsp").forward(request, response);
            }

        } catch (Exception e) {
            request.setAttribute("errorMessage", "Error: " + e.getMessage());
            request.getRequestDispatcher("courses/add-course.jsp").forward(request, response);
        }
    }

    private void updateCourse(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            int courseId = Integer.parseInt(request.getParameter("courseId"));
            String courseCode = request.getParameter("courseCode").trim();
            String courseName = request.getParameter("courseName").trim();
            int credits = Integer.parseInt(request.getParameter("credits"));
            String semester = request.getParameter("semester");
            String academicYear = request.getParameter("academicYear").trim();
            String instructor = request.getParameter("instructor");
            String status = request.getParameter("status");
            String deptIdStr = request.getParameter("departmentId");
            String maxStudentsStr = request.getParameter("maxStudents");

            Course course = new Course(courseCode, courseName, credits, semester, academicYear);
            course.setCourseId(courseId);
            course.setInstructor(instructor != null ? instructor.trim() : null);
            course.setStatus(status);
            if (deptIdStr != null && !deptIdStr.isEmpty()) {
                course.setDepartmentId(Integer.parseInt(deptIdStr));
            }
            if (maxStudentsStr != null && !maxStudentsStr.isEmpty()) {
                course.setMaxStudents(Integer.parseInt(maxStudentsStr));
            }

            boolean success = courseDAO.updateCourse(course);

            if (success) {
                response.sendRedirect("courses");
            } else {
                request.setAttribute("errorMessage", "Failed to update course");
                request.setAttribute("course", course);
                request.getRequestDispatcher("courses/edit-course.jsp").forward(request, response);
            }

        } catch (Exception e) {
            request.setAttribute("errorMessage", "Error: " + e.getMessage());
            request.getRequestDispatcher("courses/edit-course.jsp").forward(request, response);
        }
    }

    private void deleteCourse(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        int courseId = Integer.parseInt(request.getParameter("id"));
        courseDAO.deleteCourse(courseId);
        response.sendRedirect("courses");
    }

    private void enrollStudent(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            int studentId = Integer.parseInt(request.getParameter("studentId"));
            int courseId = Integer.parseInt(request.getParameter("courseId"));

            boolean success = courseDAO.enrollStudent(studentId, courseId);

            if (success) {
                response.sendRedirect("courses");
            } else {
                request.setAttribute("errorMessage", "Failed to enroll student. May already be enrolled.");
                showEnrollForm(request, response);
            }

        } catch (Exception e) {
            request.setAttribute("errorMessage", "Error: " + e.getMessage());
            showEnrollForm(request, response);
        }
    }

    private void dropStudent(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        int studentId = Integer.parseInt(request.getParameter("studentId"));
        int courseId = Integer.parseInt(request.getParameter("courseId"));
        courseDAO.dropStudent(studentId, courseId);
        response.sendRedirect("courses");
    }
}
