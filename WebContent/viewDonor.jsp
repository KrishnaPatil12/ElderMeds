<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ page import="java.sql.*" %>
<%@ page import="com.eldermeds.Dbconnection" %>
<!DOCTYPE html>
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>View Donor</title>

 <link href="https://fonts.googleapis.com/css2?family=Montserrat&family=Poppins:ital,wght@0,100;0,200;0,300;0,400;0,500;0,600;0,700;0,800;0,900;1,100;1,200;1,300;1,400;1,500;1,600;1,700;1,800;1,900&display=swap"
      rel="stylesheet" />

<style>
  body {
    font-family: 'Poppins', sans-serif;
    background: linear-gradient(135deg, #effefe, #93c9cf);
    color: #333;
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
    max-width: 1000px;
    margin: auto;
    border-collapse: collapse;
    background-color: #fff;
    box-shadow: 0 8px 20px rgba(0, 0, 0, 0.08);
    border-radius: 10px;
    overflow: hidden;
  }

  th, td {
    padding: 14px 20px;
    text-align: center;
    border-bottom: 1px solid #eee;
  }

  th {
    background-color: #0b757f;
    color: #fff;
  }

  tr:hover {
    background-color:#ceeaeb;
    transition: background 0.3s ease;
  }

  tr:last-child td {
    border-bottom: none;
  }
</style>
</head>
<body>

<%
Connection con = Dbconnection.connect();
try {
	PreparedStatement pstmt = con.prepareStatement("SELECT * FROM donor");
	ResultSet rs = pstmt.executeQuery();
%>

<h2>Donors of ElderMeds</h2>
<table>
  <tr>
    <th>Contact ID</th>
    <th>Name</th>
    <th>Email</th>
  </tr>

<% while (rs.next()) { %>
  <tr>
    <td><%= rs.getInt(1) %></td>
    <td><%= rs.getString(2) %></td>
    <td><%= rs.getString(3) %></td>
  </tr>
<% }
  } catch (Exception e) {
    e.printStackTrace();
  }
%>

</table>
</body>
</html>
