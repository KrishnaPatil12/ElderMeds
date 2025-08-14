<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1"%>
<%@ page import="java.sql.*" %>
<%@ page import="com.eldermeds.*" %>
<!DOCTYPE html>
<html>
<head>
  <title>Request Medicine - ElderMeds</title>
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
  </style>
</head>
<body>

<%
String medid = request.getParameter("id"); // Get from URL initially
%>

<div class="login-card">
  <h2>Request Medicine</h2>
  <form action="Creqmed.jsp" method="post">
    <input type="hidden" name="id" value="<%= medid %>">

    <label>Enter Quantity:</label>
    <input type="number" name="quan" placeholder="Medicine quantity here" required>

    <label>Enter Date:</label>
    <input type="date" name="reqdate" required>

    <button type="submit">Submit</button>
  </form>

<%
Connection con = Dbconnection.connect();

String quan = request.getParameter("quan");
String reqDate = request.getParameter("reqdate");

if(medid != null && quan != null && reqDate != null){
    int id = 0;
    int cid = Getset.getId();  // assuming caretaker id is stored here
    int mid = Integer.parseInt(medid);
    int qua = Integer.parseInt(quan);
    java.sql.Date requestDate = java.sql.Date.valueOf(reqDate);

    try{
        PreparedStatement pstmt = con.prepareStatement("INSERT INTO requests VALUES (?, ?, ?, ?, ?, ?)");
        pstmt.setInt(1, id); // auto-increment will handle this
        pstmt.setInt(2, cid);
        pstmt.setInt(3, mid);
        pstmt.setInt(4, qua);
        pstmt.setDate(5, requestDate);
        pstmt.setString(6, "Pending");

        int i = pstmt.executeUpdate();
        if(i > 0){
            out.println("<p style='color:green; margin-top:15px;'>Medicine Requested Successfully!</p>");
        } else {
            out.println("<p style='color:red; margin-top:15px;'>Failed to request medicine. Try again!</p>");
        }
    } catch(Exception e){
        e.printStackTrace(); // display error
    }
}
%>
</div>
</body>
</html>
