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
<h1>Pending Fuel Station</h1>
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
              
        </tr>
 <%
 int Station_Id=Integer.parseInt(request.getParameter("station_id"));
        Connection con = DbConnection.connect();
        try {
        	
            PreparedStatement pstmt = con.prepareStatement("update fuel_station set status=? where station_id=?");
           pstmt.setString(1, "Disapproved");
           pstmt.setInt(2, Station_Id);
             int i = pstmt.executeUpdate();
    %>
    
        <% if(i>0){
        	response.sendRedirect("f_11_view_pending_fuelStation.jsp");
        }else{
        	response.sendRedirect("error.html");
        }
        %>
    </table>
    <%
        } catch (SQLException e) {
            e.printStackTrace();
        }
    %>
</center>


</body>
</html>