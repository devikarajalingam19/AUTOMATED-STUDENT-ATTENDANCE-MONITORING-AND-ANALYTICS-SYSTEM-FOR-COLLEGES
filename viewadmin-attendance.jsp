<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.sql.*" %>
<%@ page import="java.util.*" %>
<%@ page import="com.connection.DbConnection" %>

<%
    Connection conn = null;
    PreparedStatement stmt = null;
    ResultSet rs = null;
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>View Attendance Report</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f8f9fa;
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
            width: 80%;
            margin: 50px auto;
            text-align: center;
        }
        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
        }
        th, td {
            padding: 10px;
            border: 1px solid #ccc;
            text-align: left;
        }
        th {
            background-color: #007bff;
            color: white;
        }
        tr:nth-child(even) {
            background-color: #f2f2f2;
        }
        .filter-container {
            margin-bottom: 20px;
        }
        .btn {
            padding: 8px 15px;
            border: none;
            background-color: #28a745;
            color: white;
            cursor: pointer;
            border-radius: 5px;
        }
        .btn:hover {
            background-color: #218838;
        }
    </style>
</head>
<body>
    <nav class="navbar">
        <h2>Admin - Attendance Report</h2>
        <a href="index.html">Logout</a>
    </nav>

    <div class="container">
        <h2>Student Attendance Report</h2>
        <form method="GET" class="filter-container">
            <input type="text" name="class_name" placeholder="Filter by Class" value="<%= request.getParameter("class_name") != null ? request.getParameter("class_name") : "" %>">
            <input type="date" name="date" value="<%= request.getParameter("date") != null ? request.getParameter("date") : "" %>">
            <input type="text" name="student_name" placeholder="Search by Student Name" value="<%= request.getParameter("student_name") != null ? request.getParameter("student_name") : "" %>">
            <button type="submit" class="btn">Filter</button>
        </form>

        <table>
            <tr>
                <th>Student Name</th>
                <th>Roll Number</th>
                <th>Class</th>
                <th>Date</th>
                <th>Status</th>
            </tr>

            <%
                try {
                    conn = DbConnection.getConnection();
                    String query = "SELECT s.name, s.roll_no, s.class_name, a.date, a.status FROM attendance a INNER JOIN students s ON a.student_id = s.id WHERE 1=1";
                    String className = request.getParameter("class_name");
                    String date = request.getParameter("date");
                    String studentName = request.getParameter("student_name");
                    List<String> params = new ArrayList<>();
                    if (className != null && !className.isEmpty()) {
                        query += " AND s.class_name = ?";
                        params.add(className);
                    }
                    if (date != null && !date.isEmpty()) {
                        query += " AND a.date = ?";
                        params.add(date);
                    }
                    if (studentName != null && !studentName.isEmpty()) {
                        query += " AND s.name LIKE ?";
                        params.add("%" + studentName + "%");
                    }
                    stmt = conn.prepareStatement(query);
                    for (int i = 0; i < params.size(); i++) {
                        stmt.setString(i + 1, params.get(i));
                    }
                    rs = stmt.executeQuery();
                    while (rs.next()) {
            %>
                        <tr>
                            <td><%= rs.getString("name") %></td>
                            <td><%= rs.getInt("roll_no") %></td>
                            <td><%= rs.getString("class_name") %></td>
                            <td><%= rs.getDate("date") %></td>
                            <td><%= rs.getString("status") %></td>
                        </tr>
            <%
                    }
                } catch (Exception e) {
                    out.println("<tr><td colspan='5' style='color: red;'>Error: " + e.getMessage() + "</td></tr>");
                } finally {
                    if (rs != null) rs.close();
                    if (stmt != null) stmt.close();
                    if (conn != null) conn.close();
                }
            %>
        </table>
    </div>
</body>
</html>