<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="javax.servlet.http.HttpSession" %>

<%
    // Check if admin is logged in
//    HttpSession sess = request.getSession(false);
//    if (sess == null || sess.getAttribute("adminUsername") == null) {
//        response.sendRedirect("admin-login.jsp");
//        return;
//    }
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Add Teacher</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 0;
            padding: 0;
            background-color: #f8f9fa;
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
        .navbar h2 {
            font-size: 20px;
            margin: 0;
        }
        .navbar a {
            background-color: red;
            padding: 8px 12px;
            color: white;
            text-decoration: none;
            border-radius: 5px;
        }
        .navbar a:hover {
            background-color: darkred;
        }
        .container {
            background: white;
            padding: 20px;
            border-radius: 10px;
            box-shadow: 2px 2px 10px #aaa;
            width: 400px;
            margin: 50px auto;
            text-align: center;
        }
/*        h2 {
            color: #333;
        }*/
        input {
            width: 90%;
            padding: 10px;
            margin: 10px 0;
            border: 1px solid #ccc;
            border-radius: 5px;
        }
        .btn {
            width: 100%;
            background-color: #007bff;
            color: white;
            padding: 10px;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            margin-top: 10px;
        }
        .btn:hover {
            background-color: #0056b3;
        }
    </style>
</head>
<body>

    <!-- Navbar -->
    <nav class="navbar">
        <h2>Admin Dashboard - Add Teacher</h2>
        <a href="index.html">Logout</a>
    </nav>

    <!-- Add Teacher Form -->
    <div class="container">
        <h2>Add Teacher</h2>
        <form action="AddTeacherServlet" method="post">
            <input type="text" name="name" placeholder="Enter Teacher Name" required><br>
            <input type="email" name="email" placeholder="Enter Email" required><br>
            <input type="password" name="password" placeholder="Enter Password" required><br>
            <button type="submit" class="btn">Add Teacher</button>
        </form>
    </div>

</body>
</html>
