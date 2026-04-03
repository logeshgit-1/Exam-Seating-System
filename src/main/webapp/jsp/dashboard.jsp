<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*, com.exam.util.DBConnection" %>
<%
    if (session.getAttribute("admin") == null) {
        response.sendRedirect(request.getContextPath() + "/index.jsp");
        return;
    }
    int studentCount = 0, hallCount = 0, seatedCount = 0;
    try (Connection conn = DBConnection.getConnection()) {
        ResultSet rs1 = conn.createStatement().executeQuery("SELECT COUNT(*) FROM students");
        if (rs1.next()) studentCount = rs1.getInt(1);
        ResultSet rs2 = conn.createStatement().executeQuery("SELECT COUNT(*) FROM halls");
        if (rs2.next()) hallCount = rs2.getInt(1);
        ResultSet rs3 = conn.createStatement().executeQuery("SELECT COUNT(*) FROM seating");
        if (rs3.next()) seatedCount = rs3.getInt(1);
    } catch (Exception e) {}
    String ctx = request.getContextPath();
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Dashboard</title>
    <link rel="stylesheet" href="<%= ctx %>/css/style.css">
</head>
<body>
<div class="navbar">
    <h2>&#128203; Exam Seating Arrangement System</h2>
    <div>
        <span style="font-size:13px; margin-right:10px;">Welcome, <%= session.getAttribute("admin") %></span>
        <a href="<%= ctx %>/LogoutServlet">Logout</a>
    </div>
</div>

<div class="container">
    <div class="dash-grid">
        <div class="dash-card">
            <div class="number"><%= studentCount %></div>
            <div class="label">Registered Students</div>
        </div>
        <div class="dash-card">
            <div class="number"><%= hallCount %></div>
            <div class="label">Exam Halls</div>
        </div>
        <div class="dash-card">
            <div class="number"><%= seatedCount %></div>
            <div class="label">Seats Allocated</div>
        </div>
    </div>

    <div class="nav-links">
        <a href="<%= ctx %>/StudentServlet" class="nav-link">&#128100; Manage Students</a>
        <a href="<%= ctx %>/HallServlet"    class="nav-link">&#127963; Manage Halls</a>
        <a href="<%= ctx %>/SeatingServlet" class="nav-link">&#127970; Allocate Seats</a>
        <a href="<%= ctx %>/SearchServlet"  class="nav-link">&#128269; Student Search</a>
    </div>

    <div class="card">
        <h3>Quick Seat Allocation</h3>
        <form method="post" action="<%= ctx %>/SeatingServlet">
            <div class="form-row">
                <div class="form-group">
                    <label>Exam Date</label>
                    <input type="date" name="examDate" required>
                </div>
                <div class="form-group" style="display:flex; align-items:flex-end;">
                    <button type="submit" class="btn btn-success">&#9654; Auto-Allocate Seats</button>
                </div>
            </div>
        </form>
    </div>
</div>
</body>
</html>
