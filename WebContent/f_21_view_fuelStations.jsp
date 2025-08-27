<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1"%>
<%@ page import="com.fuelservices.DbConnection" %>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="ISO-8859-1">
    <title>Approved Fuel Stations</title>
    <style>
        body {
            margin: 0;
            padding: 20px;
            font-family: Arial, sans-serif;
            background-color: transparent;
            color: #fff;
        }

        .container {
            background: rgba(0, 0, 0, 0.7);
            border-radius: 15px;
            padding: 30px;
            box-shadow: 0 5px 15px rgba(0, 0, 0, 0.5);
            animation: fadeIn 1s ease-in-out;
        }

        h1 {
            font-size: 2em;
            margin-bottom: 20px;
        }

        .button {
            display: inline-block;
            padding: 10px 20px;
            margin: 10px;
            font-size: 16px;
            color: white;
            background-color: #007bff;
            border: none;
            border-radius: 25px;
            text-decoration: none;
            transition: background-color 0.3s ease;
        }

        .button:hover {
            background-color: #0056b3;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 25px;
        }

        th, td {
            padding: 10px;
            border: 1px solid #aaa;
            text-align: center;
        }

        th {
            background-color: #222;
        }

        td {
            background-color: rgba(255, 255, 255, 0.05);
        }

        a {
            color: #00c8ff;
            text-decoration: none;
        }

        a:hover {
            text-decoration: underline;
        }

        @keyframes fadeIn {
            from {
                opacity: 0;
                transform: translateY(-10px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }
    </style>
</head>
<body>
<div class="container">


    <%
        Connection con = null;
        PreparedStatement pstmt = null;
        ResultSet rs = null;
        try {
            con = DbConnection.connect();
            pstmt = con.prepareStatement("SELECT * FROM fuel_station WHERE status=?");
            pstmt.setString(1, "Approved");
            rs = pstmt.executeQuery();
    %>
    <table>
        <tr>
            <th>Station Id</th>
            <th>Name</th>
            <th>Open Time</th>
            <th>Close Time</th>
            <th>Address</th>
            <th>Area</th>
            <th>City</th>
            <th>Pincode</th>
            <th>Petrol Qty</th>
            <th>Petrol Rate</th>
            <th>Diesel Qty</th>
            <th>Diesel Rate</th>
            <th>Contact</th>
            <th>Email</th>
            <th>Book</th>
        </tr>
        <% while(rs.next()) { %>
        <tr>
            <td><%= rs.getInt(1) %></td>
            <td><%= rs.getString(2) %></td>
            <td><%= rs.getString(3) %></td>
            <td><%= rs.getString(4) %></td>
            <td><%= rs.getString(5) %></td>
            <td><%= rs.getString(6) %></td>
            <td><%= rs.getString(7) %></td>
            <td><%= rs.getInt(8) %></td>
            <td><%= rs.getInt(9) %></td>
            <td><%= rs.getDouble(10) %></td>
            <td><%= rs.getInt(11) %></td>
            <td><%= rs.getDouble(12) %></td>
            <td><%= rs.getString(13) %></td>
            <td><%= rs.getString(14) %></td>
            <td><a href="f_24_booking.jsp?station_id=<%= rs.getInt("station_id") %>">Book</a></td>
        </tr>
        <% } %>
    </table>
    <%
        } catch (SQLException e) {
            e.printStackTrace();
    %>
        <p>Error loading data.</p>
    <%
        } finally {
            try { if (rs != null) rs.close(); } catch (SQLException e) { e.printStackTrace(); }
            try { if (pstmt != null) pstmt.close(); } catch (SQLException e) { e.printStackTrace(); }
            try { if (con != null) con.close(); } catch (SQLException e) { e.printStackTrace(); }
        }
    %>
</div>
</body>
</html>
