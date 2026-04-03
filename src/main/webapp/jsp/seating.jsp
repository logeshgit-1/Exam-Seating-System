<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*, com.exam.model.Seating" %>
<%!
    @SuppressWarnings("unchecked")
    private List<Seating> getSeatingList(HttpServletRequest request) {
        return (List<Seating>) request.getAttribute("seatingList");
    }
%>
<%
    if (session.getAttribute("admin") == null) {
        response.sendRedirect(request.getContextPath() + "/index.jsp"); return;
    }
    List<Seating> seatingList = getSeatingList(request);
    String examDate = (String) request.getAttribute("examDate");
    String ctx = request.getContextPath();
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Seating Arrangement</title>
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
        <h3>Allocate / View Seating</h3>
        <form method="post" action="<%= ctx %>/SeatingServlet">
            <div class="form-row">
                <div class="form-group">
                    <label>Exam Date</label>
                    <input type="date" name="examDate"
                           value="<%= examDate != null ? examDate : "" %>" required>
                </div>
                <div class="form-group" style="display:flex; align-items:flex-end; gap:10px;">
                    <button type="submit" class="btn btn-success">&#9654; Auto-Allocate Seats</button>
                </div>
            </div>
        </form>

        <form method="get" action="<%= ctx %>/SeatingServlet" style="margin-top:12px;">
            <div class="form-row">
                <div class="form-group">
                    <label>View Existing Allocation</label>
                    <input type="date" name="examDate"
                           value="<%= examDate != null ? examDate : "" %>">
                </div>
                <div class="form-group" style="display:flex; align-items:flex-end;">
                    <button type="submit" class="btn btn-primary">&#128269; View Seating</button>
                </div>
            </div>
        </form>
    </div>

    <% if (seatingList != null && !seatingList.isEmpty()) { %>
    <div class="card">
        <h3>Seating Chart — <%= examDate %> &nbsp;(<%= seatingList.size() %> students)</h3>
        <table>
            <thead>
                <tr><th>#</th><th>Hall</th><th>Seat No</th><th>Reg No</th><th>Student Name</th><th>Department</th></tr>
            </thead>
            <tbody>
                <% int i = 1; for (Seating s : seatingList) { %>
                <tr>
                    <td><%= i++ %></td>
                    <td><%= s.getHallName() %></td>
                    <td><strong><%= s.getSeatNumber() %></strong></td>
                    <td><%= s.getRegNo() %></td>
                    <td><%= s.getStudentName() %></td>
                    <td><%= s.getDepartment() %></td>
                </tr>
                <% } %>
            </tbody>
        </table>
    </div>
    <% } else if (examDate != null && !examDate.isEmpty()) { %>
        <div class="alert alert-error">No seating data found for this date. Try allocating first.</div>
    <% } %>
</div>
</body>
</html>
