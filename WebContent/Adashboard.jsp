<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Admin Dashboard</title>
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600&display=swap" rel="stylesheet">
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">

<style>
  * {
    box-sizing: border-box;
    margin: 0;
    padding: 0;
  }

  body {
    font-family: 'Poppins', sans-serif;
    background: linear-gradient(135deg, #effefe, #93c9cf);
    padding: 40px;
    color: #333;
    height:100vh;
  }

  .dashboard-container {
    max-width: 1200px;
    margin: auto;
  }

  h1 {
    color: #0b757f;
    margin-bottom:50px;
    text-align: center;
  }

  .card-grid {
    display: flex;
    flex-wrap: wrap;
    gap: 30px;
    justify-content: center;
  }

  .card {
    background: #ffffff;
    border-radius: 12px;
    padding: 24px;
    flex: 1 1 calc(33% - 40px);
    min-width: 260px;
    box-shadow: 0 8px 20px rgba(0, 0, 0, 0.08);
    text-align: center;
    transition: transform 0.3s ease;
  }

  .card:hover {
    transform: translateY(-6px);
  }

  .card h3 {
    color: #0b757f;
    margin-bottom: 10px;
    font-size: 18px;
  }

  .card a {
    text-decoration: none;
    display: inline-block;
    margin-top: 8px;
    color: #007bff;
    font-weight: 500;
    font-size: 14px;
    transition: color 0.2s;
  }

  .card a:hover {
    color: #0056b3;
  }

.icon-box {
  font-size: 24px;
  color: #2ca9c8;
  margin-left: 15px;
}
</style>
</head>
<body>
<div class="dashboard-container">
  <h1>Admin Dashboard</h1>
  <div class="card-grid">
    <div class="card">
      <div class="icon-box"><i class="fas fa-user-plus"></i></div>
      <h3>Add Donor</h3>
      <a href="AddDonor.jsp">Go to Add</a>
    </div>
    <div class="card">
      <div class="icon-box"><i class="fas fa-eye"></i></div>
      <h3>View Donors</h3>
      <a href="viewDonor.jsp">See List</a>
    </div>
    <div class="card">
      <div class="icon-box"><i class="fas fa-trash-alt"></i></div>
      <h3>Delete Donor</h3>
      <a href="Deletedonor.jsp">Manage</a>
    </div>

    <div class="card">
      <div class="icon-box"><i class="fas fa-pills"></i></div>
      <h3>Medicine Inventory</h3>
      <a href="medinventory.jsp">View Stock</a>
    </div>
    <div class="card">
      <div class="icon-box"><i class="fas fa-box"></i></div>
      <h3>Donation Logs</h3>
      <a href="ViewDon.jsp">View Logs</a>
    </div>
    <div class="card">
      <div class="icon-box"><i class="fas fa-clipboard"></i></div>
      <h3>Request Logs</h3>
      <a href="viewReq.jsp">View Requests</a>
    </div>
    
    <div class="card">
      <div class="icon-box"><i class="fas fa-user-plus"></i></div>
      <h3>Add Caretaker</h3>
      <a href="Addcaretaker.jsp">Go to Add</a>
    </div>
    <div class="card">
      <div class="icon-box"><i class="fas fa-eye"></i></div>
      <h3>View Caretakers</h3>
      <a href="viewCaretaker.jsp">See List</a>
    </div>
    <div class="card">
      <div class="icon-box"><i class="fas fa-trash-alt"></i></div>
      <h3>Delete Caretaker</h3>
      <a href="Deletecaretaker.jsp">Manage</a>
    </div>
  </div>
</div>
</body>
</html>
