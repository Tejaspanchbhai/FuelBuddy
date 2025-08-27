<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1"%>
<%@ page import="com.fuelservices.DbConnection" %>
<%@ page import="com.fuelservices.SetGet2" %>
<%@ page import="java.sql.*" %>
<%@ page import="java.util.Random" %>
<!DOCTYPE html>
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>View Bookings</title>
<link href="https://fonts.googleapis.com/css2?family=Poppins&display=swap" rel="stylesheet">
<style>
    body {
        font-family: 'Poppins', sans-serif;
        background: transparent;
        color: #333;
        padding: 30px;
    }

    table {
        width: 100%;
        border-collapse: collapse;
        background: rgba(255, 255, 255, 0.75);
        backdrop-filter: blur(10px);
        border-radius: 12px;
        box-shadow: 0 10px 25px rgba(0, 0, 0, 0.1);
        overflow: hidden;
    }

    th, td {
        padding: 12px 16px;
        text-align: left;
        border-bottom: 1px solid #ccc;
        font-size: 0.95em;
    }

    th {
        background-color: #0077b6;
        color: white;
        font-weight: bold;
    }

    tr:nth-child(even) {
        background-color: rgba(240, 248, 255, 0.6);
    }

    tr:hover {
        background-color: rgba(0, 119, 182, 0.1);
    }

    center {
        width: 100%;
    }
</style>
</head>
<body>
<center>

<% 
    int user_id = SetGet2.getUser_id();
    String deliveryCode = (String) session.getAttribute("deliveryCode");
    Connection con = DbConnection.connect();
    try {
        PreparedStatement pstmt = con.prepareStatement("SELECT * FROM bookings WHERE status=? AND user_id=?");
        pstmt.setString(1, "Assign");
        pstmt.setInt(2, user_id);
        ResultSet rs = pstmt.executeQuery();
    %>
    
    <table>
        <tr>
            <th>Booking Id</th>
            <th>User Id</th>
            <th>Station Id</th>
            <th>Person Id</th>
            <th>Fuel Type</th>
            <th>Quantity</th>
            <th>Total Bill</th>
            <th>Status</th>
            <th>Delivery Code</th>
        </tr>
        <% while (rs.next()) { %>
        <tr>
            <td><%= rs.getInt(1) %></td>
            <td><%= rs.getInt(2) %></td>
            <td><%= rs.getInt(3) %></td>
            <td><%= rs.getInt(4) %></td>
            <td><%= rs.getString(5) %></td>
            <td><%= rs.getInt(6) %></td>
            <td><%= rs.getInt(7) %></td>
            <td><%= rs.getString(8) %></td>
            <td><%= rs.getString(9) %></td>
        </tr>
        <% } %>
    </table>
    <%
        } catch (SQLException e) {
            e.printStackTrace();
        }
    %>
</center>
</body>
</html>
