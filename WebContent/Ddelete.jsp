<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ page import="java.sql.*" %>
<%@ page import="com.eldermeds.*" %>
<!DOCTYPE html>
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Donated Medicines</title>    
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


  a button {
    background-color:#d94738;
    color: white;
    padding: 6px 14px;
    border: none;
    border-radius: 6px;
    cursor: pointer;
    font-weight: 500;
    font-family: 'Poppins', sans-serif;
  }

  a button:hover {
    background-color: #c0392b;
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
    <th>Delete</th>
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
    <td> <a href="delmed.jsp?id=<%=rs.getInt(1)%>"><button>Delete</button></a> </td>
  </tr>
<% } %>

</table>
</body>
</html>

