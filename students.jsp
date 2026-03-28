<%@page import="com.connection.DbConnection"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*, javax.servlet.http.HttpSession" %>

<%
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
        .footer {
            margin-top: 50px;
            background-color: rgba(44, 62, 80, 0.9);
            color: white;
            padding: 10px 0;
            text-align: center;
            position: fixed;
            width: 100%;
            bottom: 0;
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
        tr:nth-child(even) {
            background-color: #f2f2f2;
        }
        .btn {
            text-decoration: none;
            padding: 5px 10px;
            margin: 5px;
            border-radius: 5px;
            display: inline-block;
        }
        .delete {
            background-color: red;
            color: white;
        }
        .export {
            background-color: green;
            color: white;
            padding: 8px 12px;
            text-decoration: none;
            border-radius: 5px;
        }
    </style>
</head>
<body>
    <nav class="navbar">
        <h2 style="color: white; font-size: 20px;">Welcome, <%= teacherName %></h2>
        <a href="index.html" class="btn" style="background-color: red; padding: 8px 12px; color: white; text-decoration: none; border-radius: 5px;">Logout</a>
    </nav>
    

    
    <h2>Student List</h2>
    <div class="container">
        <!--<a href="ExportExcelServlet" class="btn export">Export to Excel</a>-->
        <table>
            <tr>
                <th>ID</th>
                <th>Name</th>
                <th>Roll No</th>
                <th>Class</th>
                <th>Action</th>
            </tr>
            <%
                Connection conn = null;
                Statement stmt = null;
                ResultSet rs = null;
                try {
                    conn = DbConnection.getConnection();
                    stmt = conn.createStatement();
                    String sql = "SELECT * FROM students";
                    rs = stmt.executeQuery(sql);
                    while (rs.next()) {
            %>
                        <tr>
                            <td><%= rs.getInt("id") %></td>
                            <td><%= rs.getString("name") %></td>
                            <td><%= rs.getInt("roll_no") %></td>
                            <td><%= rs.getString("class_name") %></td>
                            <td>
                                <a href="DeleteStudentServlet?id=<%= rs.getInt("id") %>" class="btn delete">Delete</a>
                            </td>
                        </tr>
            <%
                    }
                } catch (Exception e) {
                    e.printStackTrace();
                } finally {
                    try {
                        if (rs != null) rs.close();
                        if (stmt != null) stmt.close();
                        if (conn != null) conn.close();
                    } catch (Exception e) {
                        e.printStackTrace();
                    }
                }
            %>
        </table>
    </div>
    
  
</body>
</html>
