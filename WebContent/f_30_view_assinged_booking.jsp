<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ page import="com.fuelservices.DbConnection" %>
<%@ page import="java.sql.*" %>
<%@ page import="java.util.Random" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>View Bookings</title>
</head>
<body>
<center>
 
    <%
        Connection con = DbConnection.connect();
        try {
            PreparedStatement pstmt = con.prepareStatement("select * from bookings where status=?");
            pstmt.setString(1, "Assign");
            ResultSet rs = pstmt.executeQuery();
            Random random = new Random();
    %>
    <table border="1">
        <tr>
            <th>Booking Id</th>
            <th>User Id</th>
            <th>Station Id</th>
            <th>Person Id</th>
            <th>Fuel Type</th>
            <th>Quantity</th>
            <th>Total Bill</th>
            <th>Status</th>
           
            <th>Action </th>
        </tr>
        <% while (rs.next()) {
            // Generate a random delivery code between 10000 and 999999999
            int deliveryCode = 10000 + random.nextInt(999999999 - 10000 + 1);
        %>
        <tr>
            <td><%= rs.getInt(1) %></td>
            <td><%= rs.getInt(2) %></td>
            <td><%= rs.getInt(3) %></td>
            <td><%= rs.getInt(4) %></td>
            <td><%= rs.getString(5) %></td>
            <td><%= rs.getInt(6) %></td>
            <td><%= rs.getInt(7) %></td>
            <td><%= rs.getString(8) %></td>
           
            <td>
                <a href="f_42_send_delivery_code.jsp?deliveryCode=<%= deliveryCode %>&booking_id=<%= rs.getInt(1) %>">Send Code</a>
            </td>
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
