<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ page import="java.sql.*" %>
<%@ page import="com.eldermeds.*" %>
<!DOCTYPE html>
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Donor Registration - ElderMeds</title>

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
    max-width: 450px;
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
  input[type="password"] {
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
</style>
</head>
<body>

<div class="login-card">
  <h2>Donor Registration</h2>
  <form action="Dregister.jsp" method="post">
    <label>Enter your Contact ID:</label>
    <input type="text" name="contact" placeholder="Contact ID here" required>

    <label>Enter your Name:</label>
    <input type="text" name="name" placeholder="Name here" required>

    <label>Enter your Email:</label>
    <input type="text" name="email" placeholder="Email here" required>

    <label>Enter your Password:</label>
    <input type="password" name="pass" placeholder="Password here" required>

    <button type="submit">Submit</button>
  </form>

<%
Connection con = Dbconnection.connect();
String conId = request.getParameter("contact");
String name = request.getParameter("name");
String email = request.getParameter("email");
String pass = request.getParameter("pass");
if (conId != null && name != null && email != null && pass != null) {
    int id = Integer.parseInt(conId);
    Getset.setId(id);
    try {
        PreparedStatement pstmt = con.prepareStatement("insert into donor values (?, ?, ?, ?)");
        pstmt.setInt(1, id);
        pstmt.setString(2, name);
        pstmt.setString(3, email);
        pstmt.setString(4, pass);
        int i = pstmt.executeUpdate();
        if (i > 0) {
            response.sendRedirect("Ddashboard.jsp");
        } else {
            out.println("<p style='color:red; margin-top:15px;'>Registration failed. Try again.</p>");
        }
    } catch (Exception e) {
        e.printStackTrace();
    }
}
%>
</div>

</body>
</html>
