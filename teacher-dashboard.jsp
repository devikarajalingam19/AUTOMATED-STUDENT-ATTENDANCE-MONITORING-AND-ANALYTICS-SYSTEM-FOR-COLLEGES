<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="javax.servlet.http.HttpSession" %>

<%
    // Check if the teacher is logged in
    HttpSession sess = request.getSession(false);
    if (sess == null || sess.getAttribute("teacherName") == null) {
        response.sendRedirect("teacher-login.jsp");
        return;
    }
    String teacherName = (String) sess.getAttribute("teacherName");
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Teacher Dashboard</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 0;
            padding: 0;
            background: url('images/5180211.jpg') no-repeat center center;
            background-size: contain;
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
        <h2 style="color: white; font-size: 20px;">Teacher Dashboard</h2>
        <a href="LogoutServlet" class="btn" style="background-color: red; padding: 8px 12px; color: white; text-decoration: none; border-radius: 5px;">Logout</a>
    </nav>

    <h2>Welcome, <%= teacherName %>!</h2>

    <div class="container">
        <div class="card">
            <h3>Take Attendance</h3>
            <p>Record student attendance quickly and efficiently.</p>
            <a href="take-attendance.jsp">Go</a>
        </div>
        <div class="card">
            <h3>View Attendance</h3>
            <p>Review attendance records for better tracking and analysis.</p>
            <a href="view-attendance.jsp">Go</a>
        </div>
        <div class="card">
            <h3>Add Students</h3>
            <p>Register new students and manage their details.</p>
            <a href="add-student.jsp">Go</a>
        </div>
        <div class="card">
            <h3>View Students</h3>
            <p>Access the list of enrolled students and their information.</p>
            <a href="students.jsp">Go</a>
        </div>
         <div class="card">
            <h3>Send Mail</h3>
            <p>Send mail to parents</p>
            <a href="view_absent_students.jsp">Go</a>
        </div>
    </div>
</body>
</html>
