<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ page import="com.fuelservices.DbConnection" %>
<%@ page import="com.fuelservices.SetGet2" %>
<%@ page import="java.sql.*" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>View Bookings</title>
</head>
<body>
<center>

    <% int user_id=SetGet2.getUser_id();
    int Booking_Id=Integer.parseInt(request.getParameter("booking_id"));
    String deliveryCode=request.getParameter("deliveryCode");
        Connection con = DbConnection.connect();
        try {
            PreparedStatement pstmt = con.prepareStatement("select * from bookings where status=? && booking_id=?");
            pstmt.setString(1, "Assign");
            pstmt.setInt(2,Booking_Id);
            ResultSet rs = pstmt.executeQuery();
            PreparedStatement pstmt2 = con.prepareStatement("update bookings Set delivery_code =? where (status=? && booking_id=?)");
            pstmt2.setString(1, deliveryCode);
            pstmt2.setString(2,"Assign");
            pstmt2.setInt(3,Booking_Id);
            int i = pstmt2.executeUpdate();
            
           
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
         
            
        </tr>
        <% while (rs.next()) {
           
            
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