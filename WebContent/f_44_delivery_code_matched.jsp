<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Delivery Code Matched</title>
</head>
<body>
<center>
<h1>Delivery Code Matched Successfully...</h1><br><br>
<form action="Delivered" method="post">
<input type="hidden" name="booking_id" value="<%= request.getParameter("booking_id") %>">
<button type="submit">Done..</button>
</form>
</center>
</body>
</html>
