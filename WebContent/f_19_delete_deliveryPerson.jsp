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
<h1>View Delivery Person </h1>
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
              <th>Delete<th>
              
              
        </tr>
 <%
         int Person_Id=Integer.parseInt(request.getParameter("person_id"));
        Connection con = DbConnection.connect();
        try {
        	
            PreparedStatement pstmt = con.prepareStatement("delete from delivery_person where person_id=?");
          
           pstmt.setInt(1, Person_Id);
             int i = pstmt.executeUpdate();
    %>
    
        <% if(i>0){
        	response.sendRedirect("f_18_view_delivery_person.jsp");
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