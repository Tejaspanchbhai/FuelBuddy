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
<%
int Person_Id=Integer.parseInt(request.getParameter("delivery_id"));
int Booking_Id=Integer.parseInt(request.getParameter("booking_id"));
Connection con = DbConnection.connect();
try {
	
    PreparedStatement pstmt = con.prepareStatement("UPDATE bookings SET status=? , delivery_id=? where booking_id=? ");
   pstmt.setString(1, "Assign");
   pstmt.setInt(2, Person_Id);
   pstmt.setInt(3, Booking_Id);
     int i = pstmt.executeUpdate();
%>

<% if(i>0){
	response.sendRedirect("f_30_view_assinged_booking.jsp");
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