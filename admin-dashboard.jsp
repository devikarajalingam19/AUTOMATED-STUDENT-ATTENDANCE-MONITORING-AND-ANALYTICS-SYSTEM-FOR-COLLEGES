<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="javax.servlet.http.HttpSession" %>

<%
    // Check if the admin is logged in
//    HttpSession sess = request.getSession(false);
//    if (sess == null || sess.getAttribute("adminUsername") == null) {
//        response.sendRedirect("admin-login.jsp");
//        return;
//    }
//    String adminUsername = (String) sess.getAttribute("adminUsername");
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Dashboard</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 0;
            padding: 0;
            background: url('images/admin-bg.jpg') no-repeat center center;
            background-size: cover;
            background-attachment: fixed;
            height: 100vh;
            text-align: center;
        }
        .navbar {
            background-color: rgba(44, 62, 80, 0.9);
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 10px 30px;
            color: white;
            height: 50px;
        }
        .container {
            display: flex;
            flex-wrap: wrap;
            justify-content: center;
            gap: 20px;
            margin-top: 30px;
        }
        .card {
            width: 250px;
            padding: 20px;
            background: white;
            border-radius: 10px;
            box-shadow: 2px 2px 10px #aaa;
            text-align: center;
        }
        .card a {
            display: block;
            padding: 12px 24px;
            font-size: 16px;
            color: white;
            background-color: #007bff;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            text-decoration: none;
            margin-top: 10px;
        }
        .card a:hover {
            background-color: #0056b3;
        }
    </style>
</head>
<body>
    <nav class="navbar">
        <h2 style="color: white; font-size: 20px;">Admin Dashboard</h2>
        <a href="index.html" class="btn" style="background-color: red; padding: 8px 12px; color: white; text-decoration: none; border-radius: 5px;">Logout</a>
    </nav>

    <h2>Welcome, Admin!</h2>

    <div class="container">
        <div class="card">
            <h3>Add Teacher</h3>
            <p>Register new teachers and manage their details.</p>
            <a href="add-teacher.jsp">Go</a>
        </div>
        <div class="card">
            <h3>View Teachers</h3>
            <p>Access the list of teachers and their details.</p>
            <a href="view-teachers.jsp">Go</a>
        </div>
        <div class="card">
            <h3>View Students</h3>
            <p>Manage and review student information.</p>
            <a href="view-students.jsp">Go</a>
        </div>
        <div class="card">
            <h3>Attendance Report</h3>
            <p>View and analyze student attendance records.</p>
            <a href="viewadmin-attendance.jsp">Go</a>
        </div>
    </div>
</body>
</html>