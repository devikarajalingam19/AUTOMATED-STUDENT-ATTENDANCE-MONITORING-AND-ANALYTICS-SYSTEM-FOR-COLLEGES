<%@page import="com.connection.DbConnection"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.sql.*, javax.servlet.http.HttpSession" %>
<%
    HttpSession sess = request.getSession(false);
    if (sess == null || sess.getAttribute("studentName") == null) {
        response.sendRedirect("student-login.jsp");
        return;
    }
    String studentName = (String) sess.getAttribute("studentName");
    int studentId = (int) sess.getAttribute("studentId");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Student Dashboard</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 0;
            padding: 0;
            background: url('images/5180211.jpg') no-repeat center center;
            background-size: cover;
            background-attachment: fixed;
            height: 100vh;
            display: flex;
            flex-direction: column;
            align-items: center;
        }

        .navbar {
            background-color: rgba(44, 62, 80, 0.9);
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 15px 30px;
            color: white;
            width: 100%;
        }

        .nav-links {
            list-style: none;
            display: flex;
            padding: 0;
            margin: 0;
        }

        .nav-links li {
            margin: 0 15px;
        }

        .nav-links a {
            text-decoration: none;
            color: white;
            font-size: 18px;
            padding: 10px 15px;
            transition: 0.3s;
        }

        .nav-links a:hover {
            background-color: #34495e;
            border-radius: 5px;
        }

        .container {
            background: white;
            padding: 20px;
            border-radius: 10px;
            box-shadow: 2px 2px 10px #aaa;
            width: 400px;
            text-align: center;
            margin-top: 30px;
        }

        h2, h3 {
            color: #333;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
        }

        th, td {
            border: 1px solid #ddd;
            padding: 10px;
            text-align: center;
        }

        th {
            background-color: #007bff;
            color: white;
        }

        .logout {
            display: block;
            margin-top: 15px;
            text-decoration: none;
            color: white;
            background: red;
            padding: 10px;
            border-radius: 5px;
        }
    </style>
</head>
<body>
    <nav class="navbar">
        <ul class="nav-links">
            <li><a href="index.jsp">Home</a></li>
            <li><a href="student-login.jsp">Student</a></li>
            <li><a href="teacher-login.jsp">Teacher</a></li>
            <li><a href="admin-login.jsp">Admin</a></li>
        </ul>
    </nav>

    <div class="container">
        <h2>Welcome, <%= studentName %></h2>
        <h3>Your Attendance Report</h3>
        <table>
            <tr>
                <th>Date</th>
                <th>Status</th>
            </tr>
            <%
                Connection conn = null;
                PreparedStatement pst = null;
                ResultSet rs = null;
                try {
                    conn = DbConnection.getConnection();
                    String sql = "SELECT date, status FROM attendance WHERE student_id = ?";
                    pst = conn.prepareStatement(sql);
                    pst.setInt(1, studentId);
                    rs = pst.executeQuery();
                    while (rs.next()) {
            %>
                        <tr>
                            <td><%= rs.getDate("date") %></td>
                            <td><%= rs.getString("status") %></td>
                        </tr>
            <%
                    }
                } catch (Exception e) {
                    e.printStackTrace();
                } finally {
                    if (rs != null) rs.close();
                    if (pst != null) pst.close();
                    if (conn != null) conn.close();
                }
            %>
        </table>
        <a href="LogoutServlet" class="logout">Logout</a>
    </div>
</body>
</html>
