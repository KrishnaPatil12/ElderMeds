<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ page import="java.sql.*" %>
<%@ page import="com.eldermeds.*" %>
<!DOCTYPE html>
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Request Status</title>

<link href="https://fonts.googleapis.com/css2?family=Montserrat&family=Poppins&display=swap" rel="stylesheet" />

<style>
  body {
    font-family: 'Poppins', sans-serif;
    background: linear-gradient(135deg, #effefe, #93c9cf);
    margin: 0;
    padding: 40px;
    height:100vh;
  }

  h2 {
    font-family: 'Montserrat', sans-serif;
    color: #0b757f;
    text-align: center;
    margin-bottom: 30px;
  }

  table {
    width: 90%;
    max-width: 1100px;
    margin: auto;
    border-collapse: collapse;
    background-color: #fff;
    box-shadow: 0 8px 20px rgba(0, 0, 0, 0.08);
    border-radius: 10px;
    overflow: hidden;
  }

  th, td {
    padding: 14px 18px;
    text-align: center;
    border-bottom: 1px solid #eee;
    font-size: 15px;
  }

  th {
    background-color: #0b757f;
    color: #fff;
  }

  tr:hover {
    background-color: #ceeaeb;
    transition: background 0.3s ease;
  }

  tr:last-child td {
    border-bottom: none;
  }

  .no-data {
    text-align: center;
    color: #444;
    font-size: 18px;
    margin-top: 40px;
  }
</style>
</head>
<body>

<%
Connection con=Dbconnection.connect();
try{
	int id=Getset.getId();
	PreparedStatement pstmt=con.prepareStatement("Select * from requests where caretakerContactId=?");
	pstmt.setInt(1,id);
	ResultSet rs=pstmt.executeQuery();
	if(rs.next()){
%>

<h2>Request Status of ElderMeds</h2>

<table>
<tr>
	<th>Id</th>
	<th>Your ContactId</th>
	<th>MedicineId</th>
	<th>Quantity Requested</th>
	<th>Request date</th>
	<th>Status</th>
</tr>

<% while(rs.next()){ %>
<tr>
	<td> <%= rs.getInt(1) %> </td>
	<td> <%= rs.getInt(2) %> </td>
	<td> <%= rs.getInt(3) %> </td>
	<td> <%= rs.getInt(4) %> </td>
	<td> <%= rs.getDate(5) %> </td>
	<td> <%= rs.getString(6) %> </td>
</tr>
<% }
} else {
	out.println("<div class='no-data'>No request Found</div>");
}
} catch(Exception e){
	e.printStackTrace();
}
%>

</body>
</html>
