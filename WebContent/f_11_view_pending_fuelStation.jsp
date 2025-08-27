<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
 <%@ page import="com.fuelservices.DbConnection" %>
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
    
        Connection con = DbConnection.connect();
        try {
            PreparedStatement pstmt = con.prepareStatement("select * from fuel_station where status=?");
            pstmt.setString(1,"pending");
            ResultSet rs = pstmt.executeQuery();
    %>
    <table border="1">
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
              <th>Diesel rate</th>
              <th>Contact</th>
              <th>Email</th>
              <th>Status</th>
              <th>Approved</th>
              <th>Disapproved</th>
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
                <td><%= rs.getInt(10) %></td>
                 <td><%= rs.getInt(11) %></td>
                  <td><%= rs.getInt(12) %></td>
                   <td><%= rs.getString(13) %></td>
                    <td><%= rs.getString(14) %></td>
                     <td><%= rs.getString(16) %></td>
                    <td><a href="f_14_approveFuelStation.jsp?station_id=<%= rs.getInt(1) %>">Approved</a></td>
                    <td><a href="f_15_disapproveFuelStation.jsp?station_id=<%= rs.getInt(1) %>">Disapproved</a></td>
        </tr>
        <% } %>
    </table>
    <%
    
        } catch (SQLException e) {
            e.printStackTrace();
        }
    %>
   

 </center><br><br>
    <center>
    
    </center>
</body>
</html>