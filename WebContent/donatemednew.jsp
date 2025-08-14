<%@ page import="java.sql.*, java.io.*, javax.servlet.*, javax.servlet.http.*, javax.servlet.annotation.*" %>
<%@ page import="com.eldermeds.*" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%
request.setCharacterEncoding("UTF-8");

try {
    String med = request.getParameter("med");
    String qua = request.getParameter("qua");
    String exp = request.getParameter("exp");
    String don = request.getParameter("don");
    Part filePart = request.getPart("image"); // Part object for the file
    System.out.println("med = " + med);
    System.out.println("qua = " + qua);
    System.out.println("exp = " + exp);
    System.out.println("don = " + don);
    System.out.println("file = " + filePart);
    if (med == null || qua == null || exp == null || don == null || filePart == null || filePart.getSize() == 0) {
%>
    System.out.println("med = " + med);
    System.out.println("qua = " + qua);
    System.out.println("exp = " + exp);
    System.out.println("don = " + don);
    System.out.println("file = " + filePart);
    <script>
      alert("All fields are required! Make sure image is selected.");
      window.history.back();
    </script>
<%
    } else {
        // Connect to your DB (replace with your DB logic)
        Connection con = Dbconnection.connect(); // your existing method

        // Get file input stream
        InputStream inputStream = filePart.getInputStream();
		int id=0;
        int did = 2; // default donor ID or get from session
        int quantity = Integer.parseInt(qua);
        java.sql.Date expiryDate = java.sql.Date.valueOf(exp);
        java.sql.Date donationDate = java.sql.Date.valueOf(don);

        PreparedStatement ps = con.prepareStatement("INSERT INTO medicinesnew  VALUES (?, ?, ?, ?, ?, ?,?)");
        ps.setInt(1, id);
        ps.setInt(2, did);
        ps.setString(3, med);
        ps.setInt(4, quantity);
        ps.setDate(5, expiryDate);
        ps.setDate(6, donationDate);
        ps.setBlob(7, inputStream);

        int result = ps.executeUpdate();

        if (result > 0) {
%>
    <script>
      alert("Medicine donated successfully!");
      window.location.href = "donatemedform.jsp"; // or anywhere else
    </script>
<%
        } else {
%>
    <script>
      alert("Failed to insert medicine.");
      window.history.back();
    </script>
<%
        }
    }
} catch (Exception e) {
    out.println("<p style='color:red;'>Error: " + e.getMessage() + "</p>");
    e.printStackTrace(); // Show full trace in JSP for debugging
}
%>
