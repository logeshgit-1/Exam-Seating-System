package com.exam.servlet;

import com.exam.dao.SeatingDAO;
import com.exam.model.Seating;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.SQLException;
import java.util.List;

public class SeatingServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("admin") == null) {
            response.sendRedirect(request.getContextPath() + "/index.jsp");
            return;
        }
        String examDate = request.getParameter("examDate");
        SeatingDAO dao = new SeatingDAO();
        try {
            String result = dao.allocateSeats(examDate);
            if (result.startsWith("SUCCESS:")) {
                request.setAttribute("success", result.substring(8));
                request.setAttribute("seatingList", dao.getSeatingByDate(examDate));
            } else {
                request.setAttribute("error", result);
            }
            request.setAttribute("examDate", examDate);
        } catch (SQLException e) {
            request.setAttribute("error", "Database error: " + e.getMessage());
        }
        request.getRequestDispatcher("/jsp/seating.jsp").forward(request, response);
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("admin") == null) {
            response.sendRedirect(request.getContextPath() + "/index.jsp");
            return;
        }
        String examDate = request.getParameter("examDate");
        if (examDate != null && !examDate.isEmpty()) {
            try {
                request.setAttribute("seatingList", new SeatingDAO().getSeatingByDate(examDate));
                request.setAttribute("examDate", examDate);
            } catch (SQLException e) {
                request.setAttribute("error", "Error: " + e.getMessage());
            }
        }
        request.getRequestDispatcher("/jsp/seating.jsp").forward(request, response);
    }
}
