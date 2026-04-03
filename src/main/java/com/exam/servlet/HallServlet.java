package com.exam.servlet;

import com.exam.dao.HallDAO;
import com.exam.model.Hall;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.SQLException;
import java.util.List;

public class HallServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("admin") == null) {
            response.sendRedirect(request.getContextPath() + "/index.jsp");
            return;
        }
        String hallName = request.getParameter("hallName").trim();
        int capacity    = Integer.parseInt(request.getParameter("capacity"));

        try {
            new HallDAO().addHall(new Hall(0, hallName, capacity));
            request.setAttribute("success", "Hall '" + hallName + "' added successfully!");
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
            request.setAttribute("halls", new HallDAO().getAllHalls());
        } catch (SQLException e) {
            request.setAttribute("error", "Failed to load halls: " + e.getMessage());
        }
        request.getRequestDispatcher("/jsp/halls.jsp").forward(request, response);
    }
}
