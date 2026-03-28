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
    <title>View Attendance</title>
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
            width: 80%;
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
        th {
            background-color: #007bff;
            color: white;
        }
        .btn {
            background-color: red;
            padding: 8px 12px;
            color: white;
            text-decoration: none;
            border-radius: 5px;
        }
    </style>
</head>
<body>
    <nav class="navbar">
        <h2 style="color: white; font-size: 20px;">View Attendance</h2>
        <a href="index.html" class="btn">Logout</a>
    </nav>
    
    <h2>Attendance Records - <%= teacherName %></h2>

    <div class="container">
        <table>
            <tr>
                <th>Date</th>
                <th>Student Name</th>
                <th>Status</th>
            </tr>

            <%
                try {
                    Connection conn = DbConnection.getConnection();
                    if (conn == null) {
                        throw new RuntimeException("Database connection failed!");
                    }

                    String sql = "SELECT a.date, s.name, a.status FROM attendance a JOIN students s ON a.student_id = s.id";
                    PreparedStatement pst = conn.prepareStatement(sql);
                    ResultSet rs = pst.executeQuery();

                    boolean hasData = false;

                    while (rs.next()) {
                        hasData = true;
            %>
            <tr>
                <td><%= rs.getDate("date") %></td>
                <td><%= rs.getString("name") %></td>
                <td>
                    <% if ("Present".equalsIgnoreCase(rs.getString("status"))) { %>
                        ✅ Present
                    <% } else { %>
                        ❌ Absent
                    <% } %>
                </td>
            </tr>
            <%
                    }
                    if (!hasData) {
            %>
            <tr>
                <td colspan="3">No attendance records found.</td>
            </tr>
            <%
                    }
                    conn.close();
                } catch (Exception e) {
                    e.printStackTrace();
            %>
            <tr>
                <td colspan="3">Error fetching attendance records: <%= e.getMessage() %></td>
            </tr>
            <%
                }
            %>

        </table>
    </div>
</body>
</html>