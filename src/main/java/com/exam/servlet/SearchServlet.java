package com.exam.servlet;

import com.exam.dao.SeatingDAO;
import com.exam.model.Seating;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.SQLException;

public class SearchServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String regNo    = request.getParameter("regNo").trim();
        String examDate = request.getParameter("examDate").trim();
        try {
            Seating seat = new SeatingDAO().getSeatingByRegNo(regNo, examDate);
            if (seat != null) {
                request.setAttribute("seat", seat);
            } else {
                request.setAttribute("error", "No seat found for this registration number on the given date.");
            }
        } catch (SQLException e) {
            request.setAttribute("error", "Database error: " + e.getMessage());
        }
        request.setAttribute("regNo", regNo);
        request.setAttribute("examDate", examDate);
        request.getRequestDispatcher("/jsp/search.jsp").forward(request, response);
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.getRequestDispatcher("/jsp/search.jsp").forward(request, response);
    }
}
