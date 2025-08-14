<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ page import="java.sql.*" %>
<%@ page import="com.eldermeds.Dbconnection" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Appointment</title>
<link
  href="https://fonts.googleapis.com/css2?family=Montserrat&family=Poppins:ital,wght@0,100;0,200;0,300;0,400;0,500;0,600;0,700;0,800;0,900;1,100;1,200;1,300;1,400;1,500;1,600;1,700;1,800;1,900&display=swap"
  rel="stylesheet"
/>
<style>
body {
  font-family: "Poppins", sans-serif;
  background: #ebf9fb;
  margin: 0;
  padding: 0;
  text-align:center;
}
h1,h2,h3{
  font-family: "Montserrat", sans-serif;
}
.form-wrapper {
  display: flex;
  justify-content: center;
  align-items: center;
  height: 100%;
  min-height: 80vh;
}
.form-card {
  background: #ffffff;
  padding: 40px;
  border-radius: 12px;
  box-shadow: 0 8px 20px rgba(0, 0, 0, 0.08);
  width: 100%;
  max-width: 450px;
}
.form-card h2 {
  color: #0b757f;
  text-align: center;
  margin-bottom: 30px;
  font-size: 24px;
}
label {
  text-align:left;
  display: block;
  margin-bottom: 8px;
  font-weight: 500;
  color: #0b757f;
}
input[type="text"],
input[type="email"],
input[type="date"] {
  width: 100%;
  padding: 10px 14px;
  margin-bottom: 20px;
  border: 1px solid #cceeef;
  border-radius: 8px;
  background: #f9fdfd;
  transition: border-color 0.3s ease;
  font-family: 'Poppins', sans-serif;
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
  font-family: 'Poppins', sans-serif;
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

<div class="form-wrapper">
  <div class="form-card">
    <h2>Book Appointment</h2>
    <form action="appointment.jsp" >
      <label>Enter Your Name:</label>
      <input type="text" name="name" placeholder="Name here" required>

      <label>Enter Your Email:</label>
      <input type="email" name="email" placeholder="Email here" required>

      <label>Select Appointment Date:</label>
      <input type="date" name="date" required>

      <button type="submit">Book</button>
    </form>
  </div>
</div>

<%
String name = request.getParameter("name");
String email = request.getParameter("email");
String date = request.getParameter("date");

if(name != null && email != null && date != null){
    Connection con = Dbconnection.connect();
    try{
        PreparedStatement pstmt = con.prepareStatement("INSERT INTO appointments(name, email, date) VALUES (?, ?, ?)");
        pstmt.setString(1, name);
        pstmt.setString(2, email);
        pstmt.setString(3, date);
        int i = pstmt.executeUpdate();
        if(i > 0){
            out.println("<p style='color:green;'>Appointment Booked Successfully!<br>We'll Let you Know the time soon on your email.</p>");
        } else {
            out.println("<p style='color:red;'>Failed to Book Appointment. Try again!</p>");
        }
    } catch(Exception e){
        e.printStackTrace();
    }
}
%>

</body>
</html>
