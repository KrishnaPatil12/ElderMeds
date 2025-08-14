<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1"%>
<%@ page import="java.sql.*" %>
<%@ page import="com.eldermeds.Dbconnection" %>
<%@ page import="com.eldermeds.Getset" %>
<!DOCTYPE html>
<html>
<head>
  <title>My Donated Medicines</title>
  <link href="https://fonts.googleapis.com/css2?family=Montserrat&family=Poppins&display=swap" rel="stylesheet" />
  <style>
    body {
      font-family: 'Poppins', sans-serif;
      background: linear-gradient(135deg, #effefe, #93c9cf);
      padding: 40px;
      height:100vh;
    }
    h2 {
      text-align: center;
      color: #0b757f;
      font-family: 'Montserrat', sans-serif;
    }
    table {
      border-collapse: collapse;
      width: 90%;
      margin: auto;
      background-color: #ffffff;
      border-radius: 10px;
      box-shadow: 0 8px 20px rgba(0, 0, 0, 0.08);
    }
    th, td {
      padding: 12px 18px;
      text-align: center;
      border-bottom: 1px solid #ccc;
    }
    th {
      background-color: #0b757f;
      color: white;
      font-weight: 600;
    }
    tr:hover {
      background-color: #ceeaeb;
    }
    img {
      width: 80px;
      height: auto;
      border-radius: 5px;
    }
  </style>
</head>
<body>

<h2>Your Donated Medicines At ElderMeds</h2>

<table>
  <tr>
    <th>ID</th>
    <th>Medicine</th>
    <th>Quantity</th>
    <th>Expiry Date</th>
    <th>Donated Date</th>
    <th>Medicine Image</th>
  </tr>

<%
Connection con = Dbconnection.connect();
int donorId = Getset.getId(); // This is the logged-in donor's contact ID

PreparedStatement pstmt = con.prepareStatement(
    "SELECT id, medicineName, quantity, expiryDate, donationDate FROM medicinesnew WHERE donerContactId = ?"
);
pstmt.setInt(1, donorId);
ResultSet rs = pstmt.executeQuery();

while (rs.next()) {
    int id = rs.getInt("id");
%>
  <tr>
    <td><%= id %></td>
    <td><%= rs.getString("medicineName") %></td>
    <td><%= rs.getInt("quantity") %></td>
    <td><%= rs.getDate("expiryDate") %></td>
    <td><%= rs.getDate("donationDate") %></td>
    <td>
      <img src="DisplayImage?id=<%= id %>" alt="Medicine Image">
    </td>
  </tr>
<% } %>

</table>
</body>
</html>
