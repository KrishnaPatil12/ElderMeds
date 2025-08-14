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
    color: #333;
    padding: 40px;
    height:100vh;
  }

  h2 {
    text-align: center;
    color: #0b757f;
    margin-bottom: 30px;
    font-family: 'Montserrat', sans-serif;
  }

  table {
    border-collapse: collapse;
    width: 90%;
    margin: auto;
    background-color: #ffffff;
    box-shadow: 0 8px 20px rgba(0, 0, 0, 0.08);
    border-radius: 10px;
    overflow: hidden;
  }

  th, td {
    padding: 12px 18px;
    text-align: center;
    border-bottom: 1px solid #ccc;
    font-size: 15px;
  }

  th {
    background-color: #0b757f;
    color: white;
    font-weight: 600;
    font-family: 'Montserrat', sans-serif;
  }

  tr:hover {
    background-color: #ceeaeb;
  }

  a button {
    background-color: #bf4538;
    color: white;
    border: none;
    padding: 6px 14px;
    border-radius: 5px;
    font-size: 14px;
    cursor: pointer;
    transition: background-color 0.3s ease;
  }

  a button:hover {
    background-color: #e74c3c;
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
    <th>Delete</th>
  </tr>

<% while(rs.next()) { %>
  <tr>
    <td><%= rs.getInt(1) %></td>
    <td><%= rs.getString(2) %></td>
    <td><%= rs.getString(3) %></td>
    <td><%= rs.getString(4) %></td>
    <td><%= rs.getString(5) %></td>
    <td><a href="delcare.jsp?id=<%= rs.getInt(1) %>"><button>Delete</button></a></td>
  </tr>
<% }
} catch(Exception e) {
    e.printStackTrace();
}
%>

</table>
</body>
</html>
