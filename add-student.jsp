<%@page import="com.connection.DbConnection"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*, javax.servlet.http.HttpSession" %>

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
    <title>Add Student</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            text-align: center;
            background: url('images/5180211.jpg') no-repeat center center;
            background-size: cover;
            background-attachment: fixed;
            margin: 0;
            padding: 0;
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
            width: 40%;
            margin: auto;
            padding: 20px;
            background: white;
            border-radius: 10px;
            box-shadow: 2px 2px 10px #aaa;
            margin-top: 30px;
        }
        h2 {
            color: #333;
        }
        input[type="text"], input[type="number"], input[type="submit"] {
            width: 90%;
            padding: 10px;
            margin: 10px 0;
            border: 1px solid #ddd;
            border-radius: 5px;
        }
        input[type="submit"] {
            background-color: #007bff;
            color: white;
            border: none;
            cursor: pointer;
        }
        input[type="submit"]:hover {
            background-color: #0056b3;
        }
        .success {
            color: green;
        }
        .error {
            color: red;
        }
    </style>
</head>
<body>
    <nav class="navbar">
        <h2 style="color: white; font-size: 20px;">Add Student</h2>
        <a href="index.html" class="btn" style="background-color: red; padding: 8px 12px; color: white; text-decoration: none; border-radius: 5px;">Logout</a>
    </nav>
    
    <h2>Add New Student</h2>

    <div class="container">
        <% if (request.getParameter("success") != null) { %>
            <p class="success">Student added successfully!</p>
        <% } else if (request.getParameter("error") != null) { %>
            <p class="error">Error adding student. Try again.</p>
        <% } %>

        <form action="AddStudentServlet" method="post">
            <input type="text" name="name" placeholder="Enter Student Name" required>
            <input type="number" name="rollNo" placeholder="Enter Roll Number" required>
            <input type="text" name="className" placeholder="Enter Class Name" required>
            <input type="email" name="parentemail" placeholder="Enter Parent Email" required>
            <input type="submit" value="Add Student">
        </form>
    </div>
</body>
</html>
