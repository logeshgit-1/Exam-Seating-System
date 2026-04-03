<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.exam.model.Seating" %>
<%
    Seating seat   = (Seating) request.getAttribute("seat");
    String regNo   = (String)  request.getAttribute("regNo");
    String examDate= (String)  request.getAttribute("examDate");
    String ctx     = request.getContextPath();
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Find My Seat</title>
    <link rel="stylesheet" href="<%= ctx %>/css/style.css">
</head>
<body>
<div class="navbar">
    <h2>&#128203; Exam Seating Arrangement System</h2>
    <div>
        <a href="<%= ctx %>/index.jsp">Admin Login</a>
    </div>
</div>

<div class="container">
    <div class="card">
        <h3>&#128269; Find My Seat</h3>
        <form method="post" action="<%= ctx %>/SearchServlet">
            <div class="form-row">
                <div class="form-group">
                    <label>Registration Number</label>
                    <input type="text" name="regNo" placeholder="e.g. 2021CSE001"
                           value="<%= regNo != null ? regNo : "" %>" required>
                </div>
                <div class="form-group">
                    <label>Exam Date</label>
                    <input type="date" name="examDate"
                           value="<%= examDate != null ? examDate : "" %>" required>
                </div>
            </div>
            <button type="submit" class="btn btn-primary">Search Seat</button>
        </form>
    </div>

    <% String err = (String) request.getAttribute("error");
       if (err != null) { %>
        <div class="alert alert-error"><%= err %></div>
    <% } %>

    <% if (seat != null) { %>
    <div class="card">
        <div class="seat-card">
            <p style="font-size:14px; color:#555; margin-bottom:4px;">Your Hall</p>
            <div class="hall-name"><%= seat.getHallName() %></div>
            <p style="font-size:14px; color:#555; margin-top:12px; margin-bottom:4px;">Your Seat Number</p>
            <div class="seat-no"><%= seat.getSeatNumber() %></div>
            <table style="margin:20px auto; font-size:14px;">
                <tr>
                    <td style="color:#666; padding:6px 16px 6px 0;">Name</td>
                    <td style="font-weight:600;"><%= seat.getStudentName() %></td>
                </tr>
                <tr>
                    <td style="color:#666; padding:6px 16px 6px 0;">Reg No</td>
                    <td style="font-weight:600;"><%= seat.getRegNo() %></td>
                </tr>
                <tr>
                    <td style="color:#666; padding:6px 16px 6px 0;">Department</td>
                    <td style="font-weight:600;"><%= seat.getDepartment() %></td>
                </tr>
                <tr>
                    <td style="color:#666; padding:6px 16px 6px 0;">Exam Date</td>
                    <td style="font-weight:600;"><%= seat.getExamDate() %></td>
                </tr>
            </table>
        </div>
    </div>
    <% } %>
</div>
</body>
</html>
