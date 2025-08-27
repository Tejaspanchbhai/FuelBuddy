<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
    <%@ page import="com.fuelservices.DbConnection" %>
    <%@ page import="com.fuelservices.SetGet" %>
    <%@ page import="java.sql.*" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Insert title here</title>
</head>
<body>
<center>

 <%
 int station_id=SetGet.getStation_id();
        Connection con = DbConnection.connect();
        try {
            PreparedStatement pstmt = con.prepareStatement("select * from bookings where status=? and station_id=?");
            pstmt.setString(1,"pending");
            pstmt.setInt(2,station_id);
            ResultSet rs = pstmt.executeQuery();
    %>
    <table border="1">
        <tr>
            <th>Booking Id</th>
            <th>User Id</th>
           <th>Station Id</th>
             <th>Delivery Person Id</th>
              <th>Fuel Type</th>
               <th>Quantity</th>
               <th>Total Bill</th>
              <th>Status</th>
              <th>Assigned</th>
              <th>Rejected</th>
        </tr>
        <% while(rs.next()) { %>
        <tr>
            <td><%= rs.getInt(1) %></td>
            <td><%= rs.getInt(2) %></td>
            <td><%= rs.getInt(3) %></td>
            <td><%= rs.getInt(4) %></td>
             <td><%= rs.getString(5) %></td>
            <td><%= rs.getInt(6) %></td>
             <td><%= rs.getInt(7) %></td>
              <td><%= rs.getString(8) %></td>
               
                    <td><a href="f_27_assign_booking.jsp?booking_id=<%= rs.getInt(1) %>">Assign</a></td>
                    <td><a href="f_28_reject_booking.jsp?booking_id=<%= rs.getInt(1) %>">Reject</a></td>
        </tr>
        <% } %>
    </table>
    <%
    
        } catch (SQLException e) {
            e.printStackTrace();
        }
    %>
    

 </center><br><br>
   
</body>
</html>