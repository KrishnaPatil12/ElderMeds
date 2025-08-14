<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ page import="java.sql.*" %>
<%@ page import="com.eldermeds.*" %>
<!DOCTYPE html>
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Caretaker Register - ElderMeds</title>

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

  .register-card {
    background: #ffffff;
    padding: 40px;
    border-radius: 12px;
    box-shadow: 0 8px 20px rgba(0, 0, 0, 0.08);
    width: 100%;
    max-width: 420px;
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

<div class="register-card">
  <h2>Caretaker Registration</h2>
  <form action="Cregister.jsp" method="post">
    <label>Enter your Name:</label>
    <input type="text" name="Name" placeholder="Name here" required>

    <label>Enter your Home Name:</label>
    <input type="text" name="HomeName" placeholder="HomeName here" required>

    <label>Enter your Contact No:</label>
    <input type="text" name="contact" placeholder="Contact here" required>

    <label>Enter your Email:</label>
    <input type="text" name="email" placeholder="Email here" required>

    <label>Enter your Password:</label>
    <input type="password" name="pass" placeholder="Password here" required>

    <button type="submit">Submit</button>
  </form>

<%
Connection con=Dbconnection.connect();
String name=request.getParameter("Name");
String HomeName=request.getParameter("HomeName");
String contact=request.getParameter("contact");
String email=request.getParameter("email");
String pass=request.getParameter("pass");
if(email!=null && name!=null && pass!=null && HomeName!=null && contact!=null) {
    int id=0;
    try {
        PreparedStatement pstmt=con.prepareStatement("insert into caretaker values (?,?,?,?,?,?)");
        pstmt.setInt(1,id);
        pstmt.setString(2,name);
        pstmt.setString(3,HomeName);
        pstmt.setString(4,contact);
        pstmt.setString(5,email);
        pstmt.setString(6,pass);
        int i=pstmt.executeUpdate();
        Getset.setId(id);
        if(i>0){
            response.sendRedirect("Cdashboard.jsp");
        } else {
            out.println("<p style='color:red; margin-top:15px;'>Invalid! Try again</p>");
        }
    } catch(Exception e) {
        e.printStackTrace();
    }
}
%>
</div>

</body>
</html>
