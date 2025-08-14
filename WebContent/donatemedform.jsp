<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
  <title>Donate Medicine</title>
  <link href="https://fonts.googleapis.com/css2?family=Montserrat&family=Poppins&display=swap" rel="stylesheet" />
  <style>
    body {
      font-family: 'Poppins', sans-serif;
      background: #ebf9fb;
      display: flex;
      justify-content: center;
      align-items: center;
      min-height: 100vh;
      margin: 0;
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
    input[type="date"],
    input[type="file"] {
      width: 100%;
      padding: 10px 14px;
      margin-bottom: 20px;
      border: 1px solid #cceeef;
      border-radius: 8px;
      background: #f9fdfd;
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
    }
    button:hover {
      background: #095e66;
    }
  </style>
</head>
<body>
  <div class="login-card">
    <h2>Donate Medicine</h2>
    <form action="Donatemed" method="post" enctype="multipart/form-data"> <!-- enctype because by default browser only get text,image,
    radio buttons and all if we want to set an image then it is multiPart means multiple parts of data img is sent in chunks-->
    
      <label>Enter Medicine Name:</label>
      <input type="text" name="med" required>

      <label>Enter Medicine Quantity:</label>
      <input type="number" name="qua" required>

      <label>Enter Expiry Date:</label>
      <input type="date" name="exp" required>

      <label>Enter Donation Date:</label>
      <input type="date" name="don" required>

      <label>Medicine Image:</label>
      <input type="file" name="image" id="imageInput" accept="image/*" required> <!-- allows only image of any type not other content accept -->
      <img id="preview" style="max-width: 200px; margin-top: 10px;">

      <button type="submit">Submit</button>
    </form>
  </div>

  <script>
    document.getElementById('imageInput').addEventListener('change', function(event) {
      const file = event.target.files[0];
      if (file) {
        const reader = new FileReader();
        reader.onload = function(e) {
          document.getElementById('preview').src = e.target.result;
        };
        reader.readAsDataURL(file);
      }
    });
  </script>
</body>
</html>
