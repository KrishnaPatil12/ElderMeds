<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ page import="java.sql.*" %>
<%@ page import="com.eldermeds.Dbconnection" %>
<!DOCTYPE html>
<html>
<head>
  <title>Medicine Inventory</title>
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
      a button {
    background-color:#d94738;
    color: white;
    padding: 6px 14px;
    border: none;
    border-radius: 6px;
    cursor: pointer;
    font-weight: 500;
    font-family: "Poppins", sans-serif;
  }

  a button:hover {
    background-color: #c0392b;
  }
  </style>
</head>
<body>

<h2>Medicine Inventory of ElderMeds</h2>

<table>
  <tr>
    <th>ID</th>
    <th>Donor Contact</th>
    <th>Donor Name</th>
    <th>Medicine</th>
    <th>Quantity</th>
    <th>Expiry</th>
    <th>Donated On</th>
    <th>Image</th>
    <th>Delete</th>
  </tr>

<%
Connection con = Dbconnection.connect();
PreparedStatement pstmt = con.prepareStatement("SELECT * FROM medicinesnew WHERE expiryDate >= CURRENT_DATE AND quantity > 0");
ResultSet rs = pstmt.executeQuery();

while(rs.next()) {
    int id = rs.getInt("id");
    int donorContact = rs.getInt("donerContactId");

    String donorName = "N/A";
    PreparedStatement ps = con.prepareStatement("SELECT name FROM donor WHERE contact = ?");
    ps.setInt(1, donorContact);
    ResultSet rst = ps.executeQuery();
    if (rst.next()) {
        donorName = rst.getString("name");
    }
%>
  <tr>
    <td><%= id %></td>
    <td><%= donorContact %></td>
    <td><%= donorName %></td>
    <td><%= rs.getString("medicineName") %></td>
    <td><%= rs.getInt("quantity") %></td>
    <td><%= rs.getDate("expiryDate") %></td>
    <td><%= rs.getDate("donationDate") %></td>
    <td>
      <img src="DisplayImage?id=<%= id %>" alt="Medicine Image">
    </td>
    <td><a href="delinv.jsp?id=<%=rs.getInt(1)%>"><button>Delete</button></a> </td>
  </tr>
<% } %>

</table>
</body>
</html>
