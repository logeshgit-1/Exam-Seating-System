<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Exam Seating - Login</title>
    <link rel="stylesheet" href="<%= request.getContextPath() %>/css/style.css">
</head>
<body>
<div class="login-wrapper">
    <div class="login-box">
        <h2>&#128203; Exam Seating</h2>
        <p>Arrangement System — Admin Login</p>

        <% String error = (String) request.getAttribute("error");
           if (error != null) { %>
            <div class="alert alert-error"><%= error %></div>
        <% } %>

        <form method="post" action="<%= request.getContextPath() %>/LoginServlet">
            <div class="form-group">
                <label>Username</label>
                <input type="text" name="username" placeholder="Enter username" required>
            </div>
            <div class="form-group">
                <label>Password</label>
                <input type="password" name="password" placeholder="Enter password" required>
            </div>
            <button type="submit" class="btn btn-primary" style="width:100%; margin-top:8px;">Login</button>
        </form>

        <p style="text-align:center; margin-top:16px; font-size:12px; color:#888;">
            Student? <a href="<%= request.getContextPath() %>/SearchServlet" style="color:#1a237e;">Check your seat here</a>
        </p>
    </div>
</div>
</body>
</html>
