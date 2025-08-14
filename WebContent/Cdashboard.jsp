<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Caretaker Dashboard - ElderMeds</title>

<link href="https://fonts.googleapis.com/css2?family=Montserrat&family=Poppins&display=swap" rel="stylesheet" />

<style>
  body {
    font-family: 'Poppins', sans-serif;
    background: linear-gradient(135deg, #effefe, #93c9cf);
    margin: 0;
    padding: 0;
    min-height: 100vh;
    display: flex;
    justify-content: center;
    align-items: center;
  }

  .dashboard-card {
    background: #ffffff;
    padding: 40px;
    border-radius: 16px;
    box-shadow: 0 8px 20px rgba(0, 0, 0, 0.1);
    text-align: center;
    max-width: 400px;
    width: 90%;
  }

  h2 {
    font-family: 'Montserrat', sans-serif;
    color: #0b757f;
    margin-bottom: 30px;
  }

  a {
    display: block;
    margin: 12px 0;
    text-decoration: none;
    color: #0b757f;
    font-weight: 500;
    border: 1px solid #cceeef;
    padding: 10px 15px;
    border-radius: 8px;
    background:  #e8f4f4;
    transition: all 0.3s ease;
  }

  a:hover {
    background-color: #0b757f;
    color: white;
    border-color: #0b757f;
  }
</style>

</head>
<body>

<div class="dashboard-card">
  <h2>Caretaker Dashboard</h2>
  <a href="Creqtable.jsp">Request Medicines</a>
  <a href="Cviewreq.jsp">View Request Status</a>
</div>

</body>
</html>
