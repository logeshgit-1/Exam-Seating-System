<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*, com.exam.model.Hall" %>
<%
    if (session.getAttribute("admin") == null) {
        response.sendRedirect(request.getContextPath() + "/index.jsp"); return;
    }
    List<Hall> halls = (List<Hall>) request.getAttribute("halls");
    String ctx = request.getContextPath();
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Manage Halls</title>
    <link rel="stylesheet" href="<%= ctx %>/css/style.css">
</head>
<body>
<div class="navbar">
    <h2>&#128203; Exam Seating Arrangement System</h2>
    <div>
        <a href="<%= ctx %>/jsp/dashboard.jsp">Dashboard</a>
        <a href="<%= ctx %>/LogoutServlet">Logout</a>
    </div>
</div>

<div class="container">
    <% String err = (String) request.getAttribute("error");
       String suc = (String) request.getAttribute("success");
       if (err != null) { %><div class="alert alert-error"><%= err %></div><% }
       if (suc != null) { %><div class="alert alert-success">&#10003; <%= suc %></div><% } %>

    <div class="card">
        <h3>Add New Hall</h3>
        <form method="post" action="<%= ctx %>/HallServlet">
            <div class="form-row">
                <div class="form-group">
                    <label>Hall Name</label>
                    <input type="text" name="hallName" placeholder="e.g. Hall F" required>
                </div>
                <div class="form-group">
                    <label>Capacity (number of seats)</label>
                    <input type="number" name="capacity" placeholder="e.g. 50" min="1" required>
                </div>
            </div>
            <button type="submit" class="btn btn-primary">+ Add Hall</button>
        </form>
    </div>

    <div class="card">
        <h3>All Halls (<%= halls != null ? halls.size() : 0 %>)</h3>
        <% if (halls != null && !halls.isEmpty()) { %>
        <table>
            <thead>
                <tr><th>#</th><th>Hall Name</th><th>Capacity</th></tr>
            </thead>
            <tbody>
                <% int i = 1; for (Hall h : halls) { %>
                <tr>
                    <td><%= i++ %></td>
                    <td><%= h.getHallName() %></td>
                    <td><%= h.getCapacity() %> seats</td>
                </tr>
                <% } %>
            </tbody>
        </table>
        <% } else { %>
            <p style="color:#888; text-align:center; padding:20px;">No halls added yet.</p>
        <% } %>
    </div>
</div>
</body>
</html>
