<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1"%>
<%@ page import="com.fuelservices.DbConnection"%> 
<%@ page import="java.sql.*"%> 

<!DOCTYPE html>
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>View Fuel Stations</title>
<link href="https://fonts.googleapis.com/css2?family=Poppins&display=swap" rel="stylesheet">
<style>
    body {
        font-family: 'Poppins', sans-serif;
        background: #e3f2fd;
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

    a {
        color: #0077b6;
        text-decoration: none;
        font-weight: 600;
    }

    a:hover {
        text-decoration: underline;
    }

    center {
        width: 100%;
    }
</style>
</head>
<body>
<center>

<%
    String pincodeParam = request.getParameter("pincode");
    if (pincodeParam != null && !pincodeParam.isEmpty()) {
        try {
            int pincode = Integer.parseInt(pincodeParam);

            Connection con = DbConnection.connect(); 

            try {
                PreparedStatement pstmt = con.prepareStatement("select * from fuelstation where pincode=? and status=?");
                pstmt.setInt(1, pincode);
                pstmt.setString(2, "Approved");

                ResultSet rs = pstmt.executeQuery();
%>
                <table>
                    <tr>
                        <th>Id</th>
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
                        <th>Status</th>
                        <th>Action</th>
                    </tr>
<%
                    while (rs.next()) {
%>
                    <tr>
                        <td><%= rs.getInt("id") %></td>
                        <td><%= rs.getString("name") %></td>
                        <td><%= rs.getString("openTime") %></td>
                        <td><%= rs.getString("closeTime") %></td>
                        <td><%= rs.getString("address") %></td>
                        <td><%= rs.getString("area") %></td>
                        <td><%= rs.getString("city") %></td>
                        <td><%= rs.getInt("pincode") %></td>
                        <td><%= rs.getInt("petrolQty") %></td>
                        <td><%= rs.getInt("petrolRate") %></td>
                        <td><%= rs.getInt("dieselQty") %></td>
                        <td><%= rs.getInt("dieselRate") %></td>
                        <td><%= rs.getString("contact") %></td>
                        <td><%= rs.getString("email") %></td>
                        <td><%= rs.getString(16) %></td>
                        <td><a href="f_24_booking.jsp?station_id=<%= rs.getInt("id") %>">Book</a></td>
                    </tr>
<%
                    }
%>
                </table>
<%
            } catch (Exception e) {
                e.printStackTrace();
            }
        } catch (NumberFormatException e) {
            out.println("Invalid pincode value provided.");
        }
    } else {
        out.println("Pincode parameter is missing.");
    }
%>

</center>
</body>
</html>
