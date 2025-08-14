<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ page import="java.sql.*" %>
<%@ page import="com.eldermeds.*" %>
<!DOCTYPE html>
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Donate Medicine - ElderMeds</title>

<link href="https://fonts.googleapis.com/css2?family=Montserrat&family=Poppins&display=swap" rel="stylesheet" />

<style>
  body {
    font-family: 'Poppins', sans-serif;
    background: #ebf9fb;
    margin: 0;
    padding: 0;
    display: flex;
    justify-content: center;
    align-items: center;
    min-height: 100vh;
  }

  .login-card {
    background: #ffffff;
    padding: 40px;
    border-radius: 12px;
    box-shadow: 0 8px 20px rgba(0, 0, 0, 0.08);
    width: 100%;
    max-width: 500px;
    text-align: center;
  }

  h2 {
    font-family: 'Montserrat', sans-serif;
    color: #0b757f;
    margin-bottom: 30px;
  }

  label {
    display: block;
    margin-bottom: 8px;
    color: #0b757f;
    font-weight: 500;
    text-align: left;
  }

  input[type="text"],
  input[type="number"],
  input[type="date"] {
    width: 100%;
    padding: 10px 14px;
    margin-bottom: 20px;
    border: 1px solid #cceeef;
    border-radius: 8px;
    background: #f9fdfd;
    transition: border-color 0.3s ease;
  }

  input:focus {
    border-color: #2ca9c8;
    outline: none;
  }

  button {
    width: 100%;
    padding: 10px 16px;
    background: #0b757f;
    color: white;
    border: none;
    border-radius: 8px;
    font-size: 16px;
    font-weight: 500;
    cursor: pointer;
    transition: background 0.3s ease;
  }

  button:hover {
    background: #095e66;
  }
  input[type="date"] {
  appearance: none;
  background-color: #f9fdfd;
  border: 1px solid #cceeef;
  border-radius: 8px;
  padding: 10px 14px;
  font-family: 'Poppins', sans-serif;
  font-size: 12px;
  transition: border-color 0.3s ease;
}

input[type="date"]:focus {
  border-color: #2ca9c8;
  outline: none;
}

</style>
</head>
<body>

<div class="login-card">
  <h2>Donate Medicine</h2>
  <form action="Dadd.jsp" method="post">
    <label>Enter Medicine Name:</label>
    <input type="text" name="med" placeholder="Medicine name here" required>

    <label>Enter Medicine Quantity:</label>
    <input type="number" name="qua" placeholder="Medicine quantity here" required>

    <label>Enter Expiry Date:</label>
    <input type="date" name="exp" required>

    <label>Enter Donation Date:</label>
    <input type="date" name="don" required>
	 
	 <label>Medicine image here:</label>
	 <input type="file" name="img" required>
	 
    <button type="submit">Submit</button>
  </form>

<%
String med = request.getParameter("med");
String qua = request.getParameter("qua");
String exp = request.getParameter("exp");
String don = request.getParameter("don");
Connection con = Dbconnection.connect();

if (med != null && qua != null && exp != null && don != null) {
    int id = 0;
    int did = Getset.getId();
    java.sql.Date expiryDate = java.sql.Date.valueOf(exp);
    java.sql.Date donationDate = java.sql.Date.valueOf(don);
    int q = Integer.parseInt(qua);
    try {
        PreparedStatement pstmt = con.prepareStatement("insert into medicines values (?, ?, ?, ?, ?, ?)");
        pstmt.setInt(1, id);
        pstmt.setInt(2, did);
        pstmt.setString(3, med);
        pstmt.setInt(4, q);
        pstmt.setDate(5, expiryDate);
        pstmt.setDate(6, donationDate);
        int i = pstmt.executeUpdate();
        if (i > 0) {
            out.println("<p style='color:green; margin-top:15px;'>Medicine Donated Successfully!</p>");
        } else {
            out.println("<p style='color:red; margin-top:15px;'>Donation failed. Please try again.</p>");
        }
    } catch (Exception e) {
        e.printStackTrace();
    }
}
%>
</div>

</body>
</html>
