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
    <title>Take Attendance</title>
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
            width: 60%;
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
        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
        }
        th, td {
            padding: 10px;
            border: 1px solid #ddd;
            text-align: center;
        }
        .btn {
            margin-top: 20px;
            padding: 10px 20px;
            font-size: 16px;
            color: white;
            background-color: #007bff;
            border: none;
            border-radius: 5px;
            cursor: pointer;
        }
        .btn:hover {
            background-color: #0056b3;
        }
    </style>
</head>
<body>
    <nav class="navbar">
        <h2 style="color: white; font-size: 20px;">Take Attendance</h2>
        <a href="index.html" class="btn" style="background-color: red; padding: 8px 12px; color: white; text-decoration: none; border-radius: 5px;">Logout</a>
    </nav>
    
    <h2>Take Attendance - <%= teacherName %></h2>

    <div class="container">
        <form action="TakeAttendanceServlet" method="post">
            <table>
                <tr>
                    <th>Student ID</th>
                    <th>Student Name</th>
                    <th>Present</th>
                    <th>Absent</th>
                </tr>

                <%
                    try {
                        Connection conn = DbConnection.getConnection();
                        String sql = "SELECT id, name FROM students";
                        PreparedStatement pst = conn.prepareStatement(sql);
                        ResultSet rs = pst.executeQuery();

                        while (rs.next()) {
                %>
                <tr>
                    <td><%= rs.getInt("id") %></td>
                    <td><%= rs.getString("name") %></td>
                    <td>
                        <input type="radio" name="attendance_<%= rs.getInt("id") %>" value="present" required>
                    </td>
                    <td>
                        <input type="radio" name="attendance_<%= rs.getInt("id") %>" value="absent">
                    </td>
                </tr>
                <%
                        }
                        conn.close();
                    } catch (Exception e) {
                        e.printStackTrace();
                    }
                %>

            </table>

            <button type="submit" class="btn">Submit Attendance</button>
        </form>
    </div>
</body>
</html>
