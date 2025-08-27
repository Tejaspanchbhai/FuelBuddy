<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Insert title here</title>
</head>
<body>
<center>

<form action="Fuel_Booking" method="post">
<h3>Booking..</h3><br>
 <label >  Fuel Station id </label>
    <input type="text" value=<%=request.getParameter("station_id") %>  name="station_id"><br><br>
  <label for="fuels">Fuel Type:</label>
  <select name="fuels" id="fuels">
    <option value="petrol">Petrol</option>
    <option value="diesel">Diesel</option>
   
  </select><br><br><br>

     <label > Quantity of Fuel </label>
    <input type="text" placeholder="quantity" name="quantity"><br><br>

    
    
<button> Book </button><br><br>

</form>
</center>
</body>
</html>