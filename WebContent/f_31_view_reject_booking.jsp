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
            PreparedStatement pstmt = con.prepareStatement("select * from bookings where status=?");
            pstmt.setString(1,"Reject" );
            ResultSet rs = pstmt.executeQuery();
    %>
    <table border="1">
        <tr>
             <th>Booking Id</th>
            <th>User Id</th>
            <th>Station Id</th>
            <th>Person_Id</th>
            <th>Fuel Type</th>
             <th>Quantity</th>
              <th>Total bill</th>
               <th>Status</th>
              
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