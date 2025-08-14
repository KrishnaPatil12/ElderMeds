<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ page import="java.sql.*" %>
<%@ page import="com.eldermeds.Dbconnection" %>
<!DOCTYPE html>
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Donation Logs - ElderMeds</title>


<link href="https://fonts.googleapis.com/css2?family=Montserrat&family=Poppins:ital,wght@0,100;0,200;0,300;0,400;0,500;0,600;0,700;0,800;0,900;1,100;1,200;1,300;1,400;1,500;1,600;1,700;1,800;1,900&display=swap" rel="stylesheet" />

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
      img {
      width: 80px;
      height: auto;
      border-radius: 5px;
    }
</style>
</head>

<body>

<%
Connection con = Dbconnection.connect();
try {
	PreparedStatement pstmt = con.prepareStatement("SELECT * FROM medicinesnew");
	ResultSet rs = pstmt.executeQuery();

%>

<h2>Donation Logs of ElderMeds</h2>
<table>
  <tr>
    <th>Id</th>
    <th>Donor Contact ID</th>
    <th>Donor's Name</th>
    <th>Medicine Name</th>
    <th>Quantity</th>
    <th>Expiry Date</th>
    <th>Donation Date</th>
     <th>Image</th>
  </tr>

<% while(rs.next()) {
	int id = rs.getInt("id");
    int donorId = rs.getInt(2);
    String donorName = "";
    try {
        PreparedStatement ps = con.prepareStatement("SELECT name FROM donor WHERE contact = ?");
        ps.setInt(1, donorId);
        ResultSet rst = ps.executeQuery();
        if (rst.next()) {
            donorName = rst.getString(1);
        }
    } catch(Exception e) {
        
    }
%>
  <tr>
    <td><%= rs.getInt(1) %></td>
    <td><%= donorId %></td>
    <td><%= donorName %></td>
    <td><%= rs.getString(3) %></td>
    <td><%= rs.getInt(4) %></td>
    <td><%= rs.getDate(5) %></td>
    <td><%= rs.getDate(6) %></td>
        <td>
      <img src="DisplayImage?id=<%= id %>" alt="Medicine Image">
    </td>
  </tr>
<% }
} catch(Exception e) {
	e.printStackTrace();
}
%>

</table>
</body>
</html>
