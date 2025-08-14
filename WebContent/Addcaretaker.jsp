<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ page import="java.sql.*" %>
<%@ page import="com.eldermeds.Dbconnection" %>
<!DOCTYPE html>
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Add Caretaker</title>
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
  text-align: center;
}

h1, h2, h3 {
  font-family: "Montserrat", sans-serif;
}

.form-wrapper {
margin-top:20px;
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
  text-align: left;
  display: block;
  margin-bottom: 8px;
  font-weight: 500;
  color: #0b757f;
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
    <h2>Add Caretaker</h2>
    <form action="Addcaretaker.jsp">
      <label>Enter Caretaker's Name:</label>
      <input type="text" name="Name" placeholder="Name here" required>

      <label>Enter Caretaker's Home Name:</label>
      <input type="text" name="HomeName" placeholder="Home Name here" required>

      <label>Enter Caretaker's Contact:</label>
      <input type="text" name="contact" placeholder="Contact here" required>

      <label>Enter Caretaker's Email:</label>
      <input type="text" name="email" placeholder="Email here" required>

      <label>Enter Caretaker's Password:</label>
      <input type="password" name="pass" placeholder="Password here" required>

      <button type="submit">Submit</button>
    </form>
  </div>
</div>

<%
Connection con = Dbconnection.connect();
String name = request.getParameter("Name");
String HomeName = request.getParameter("HomeName");
String contact = request.getParameter("contact");
String email = request.getParameter("email");
String pass = request.getParameter("pass");

if(email != null && name != null && pass != null && HomeName != null && contact != null) {
	int id = 0;
	try {
		PreparedStatement pstmt = con.prepareStatement("insert into caretaker values (?,?,?,?,?,?)");
		pstmt.setInt(1, id);
		pstmt.setString(2, name);
		pstmt.setString(3, HomeName);
		pstmt.setString(4, contact);
		pstmt.setString(5, email);
		pstmt.setString(6, pass);
		int i = pstmt.executeUpdate();
		if(i > 0){
			out.println("<p style='color:green;'>Added Successfully !!</p>");
		} else {
			out.println("<p style='color:red;'>Invalid !! Try again</p>");
		}
	} catch(Exception e) {
		e.printStackTrace();
	}
}
%>
</body>
</html>
