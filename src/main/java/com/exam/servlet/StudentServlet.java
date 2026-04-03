package com.exam.servlet;

import com.exam.dao.StudentDAO;
import com.exam.model.Student;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.SQLException;
import java.util.List;

public class StudentServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("admin") == null) {
            response.sendRedirect(request.getContextPath() + "/index.jsp");
            return;
        }

        String action = request.getParameter("action");
        StudentDAO dao = new StudentDAO();

        try {
            if ("add".equals(action)) {
                String regNo = request.getParameter("regNo").trim();
                String name  = request.getParameter("name").trim();
                String dept  = request.getParameter("department").trim();
                int sem      = Integer.parseInt(request.getParameter("semester"));

                if (regNo.isEmpty() || name.isEmpty() || dept.isEmpty()) {
                    request.setAttribute("error", "All fields are required!");
                } else if (dao.regNoExists(regNo)) {
                    request.setAttribute("error", "Registration number already exists!");
                } else {
                    dao.addStudent(new Student(0, regNo, name, dept, sem));
                    request.setAttribute("success", "Student added successfully!");
                }
            } else if ("delete".equals(action)) {
                int id = Integer.parseInt(request.getParameter("id"));
                dao.deleteStudent(id);
                request.setAttribute("success", "Student deleted successfully!");
            }
        } catch (SQLException e) {
            request.setAttribute("error", "Database error: " + e.getMessage());
        }

        doGet(request, response);
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("admin") == null) {
            response.sendRedirect(request.getContextPath() + "/index.jsp");
            return;
        }
        try {
            request.setAttribute("students", new StudentDAO().getAllStudents());
        } catch (SQLException e) {
            request.setAttribute("error", "Failed to load students: " + e.getMessage());
        }
        request.getRequestDispatcher("/jsp/students.jsp").forward(request, response);
    }
}
