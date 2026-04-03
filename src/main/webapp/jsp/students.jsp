<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*, com.exam.model.Student" %>
<%!
    @SuppressWarnings("unchecked")
    private List<Student> getStudents(HttpServletRequest request) {
        return (List<Student>) request.getAttribute("students");
    }
%>
<%
    if (session.getAttribute("admin") == null) {
        response.sendRedirect(request.getContextPath() + "/index.jsp"); return;
    }
    List<Student> students = getStudents(request);
    String ctx = request.getContextPath();
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Manage Students</title>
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
        <h3>Add New Student</h3>
        <form method="post" action="<%= ctx %>/StudentServlet">
            <input type="hidden" name="action" value="add">
            <div class="form-row">
                <div class="form-group">
                    <label>Registration Number</label>
                    <input type="text" name="regNo" placeholder="e.g. 2021CSE001" required>
                </div>
                <div class="form-group">
                    <label>Student Name</label>
                    <input type="text" name="name" placeholder="Full name" required>
                </div>
            </div>
            <div class="form-row">
                <div class="form-group">
                    <label>Department</label>
                    <select name="department">
                        <option>CSE</option><option>ECE</option><option>EEE</option>
                        <option>MECH</option><option>CIVIL</option><option>IT</option>
                    </select>
                </div>
                <div class="form-group">
                    <label>Semester</label>
                    <select name="semester">
                        <option>1</option><option>2</option><option>3</option><option>4</option>
                        <option>5</option><option>6</option><option>7</option><option>8</option>
                    </select>
                </div>
            </div>
            <button type="submit" class="btn btn-primary">+ Add Student</button>
        </form>
    </div>

    <div class="card">
        <h3>All Students (<%= students != null ? students.size() : 0 %>)</h3>
        <% if (students != null && !students.isEmpty()) { %>
        <table>
            <thead>
                <tr><th>#</th><th>Reg No</th><th>Name</th><th>Dept</th><th>Sem</th><th>Action</th></tr>
            </thead>
            <tbody>
                <% int i = 1; for (Student s : students) { %>
                <tr>
                    <td><%= i++ %></td>
                    <td><%= s.getRegNo() %></td>
                    <td><%= s.getName() %></td>
                    <td><%= s.getDepartment() %></td>
                    <td><%= s.getSemester() %></td>
                    <td>
                        <form method="post" action="<%= ctx %>/StudentServlet"
                              onsubmit="return confirm('Delete this student?');">
                            <input type="hidden" name="action" value="delete">
                            <input type="hidden" name="id" value="<%= s.getId() %>">
                            <button type="submit" class="btn btn-danger">Delete</button>
                        </form>
                    </td>
                </tr>
                <% } %>
            </tbody>
        </table>
        <% } else { %>
            <p style="color:#888; text-align:center; padding:20px;">No students registered yet.</p>
        <% } %>
    </div>
</div>
</body>
</html>
