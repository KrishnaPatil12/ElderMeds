<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ page import="java.sql.*" %>
<%@ page import="com.eldermeds.Dbconnection" %>
<!DOCTYPE html>
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Caretakers - ElderMeds</title>

<link href="https://fonts.googleapis.com/css2?family=Montserrat&family=Poppins:wght@300;400;500;600&display=swap" rel="stylesheet" />

<style>
  body {
    font-family: 'Poppins', sans-serif;
    background: linear-gradient(135deg, #effefe, #93c9cf);
    padding: 40px;
    color: #333;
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
    margin: auto;
    border-collapse: collapse;
    background-color: #fff;
    box-shadow: 0 8px 20px rgba(0, 0, 0, 0.08);
    border-radius: 10px;
    overflow: hidden;
  }

  th, td {
    padding: 12px 18px;
    text-align: center;
    font-size: 15px;
    border-bottom: 1px solid #ccc;
  }

  th {
    background-color: #0b757f;
    color: white;
    font-family: 'Montserrat', sans-serif;
    font-weight: 600;
  }

  tr:hover {
    background-color: #ceeaeb;
  }
</style>

</head>
<body>

<%
Connection con = Dbconnection.connect();
try {
    PreparedStatement pstmt = con.prepareStatement("SELECT * FROM caretaker");
    ResultSet rs = pstmt.executeQuery();
%>

<h2>Caretakers of ElderMeds</h2>
<table>
  <tr>
    <th>Id</th>
    <th>Name</th>
    <th>Home Name</th>
    <th>Contact</th>
    <th>Email</th>
  </tr>

<% while(rs.next()) { %>
  <tr>
    <td><%= rs.getInt(1) %></td>
    <td><%= rs.getString(2) %></td>
    <td><%= rs.getString(3) %></td>
    <td><%= rs.getString(4) %></td>
    <td><%= rs.getString(5) %></td>
  </tr>
<% }
} catch(Exception e) {
    e.printStackTrace();
}
%>

</table>
</body>
</html>
