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
<h1>Assign Delivery Person</h1>
    <%
    int station_id=SetGet.getStation_id();
        int booking_Id=Integer.parseInt(request.getParameter("booking_id"));
        Connection con = DbConnection.connect();
        try {
            PreparedStatement pstmt = con.prepareStatement("select * from delivery_person where station_id=?");
            pstmt.setInt(1,station_id);
            ResultSet rs = pstmt.executeQuery();
    %>
    <table border="1">
        <tr>
            <th>Person Id</th>
             <th>Station Id</th>
            <th>Name</th>
            <th>City</th>
            <th>Contact</th>
            <th>Address</th>
             <th>Pincode</th>
              <th>Email </th>
              <th>Select<th>
              
        </tr>
        <% while(rs.next()) { %>
        <tr>
            <td><%= rs.getInt(1) %></td>
            <td><%= rs.getInt(2) %></td>
            <td><%= rs.getString(3) %></td>
            <td><%= rs.getString(4) %></td>
            <td><%= rs.getString(5) %></td>
             <td><%= rs.getString(6) %></td>
            <td><%= rs.getInt(7) %></td>
             <td><%= rs.getString(8) %></td>
             <td> <a href="f_29_select_delivery_person.jsp?delivery_id=<%= rs.getInt(1) %>&booking_id=<%=booking_Id %>">Select</a></td>
             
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