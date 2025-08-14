<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ page import="java.sql.*" %>
<%@ page import="com.eldermeds.Dbconnection" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Approve</title>
</head>
<body>
<%
String id = request.getParameter("id");
Connection con = Dbconnection.connect();

try {
	int ids=Integer.parseInt(id);
    PreparedStatement updateStatus = con.prepareStatement("update requests set status='Approved' where id=?");
    updateStatus.setInt(1,ids);
    int i = updateStatus.executeUpdate();
    if (i > 0) {
        PreparedStatement getDetails = con.prepareStatement("select medicineId, quantityRequested from requests where id=?");
        getDetails.setInt(1, ids);
        ResultSet rs = getDetails.executeQuery();
        if (rs.next()) {
            int medId = rs.getInt("medicineId");
            int reqQty = rs.getInt("quantityRequested");
            PreparedStatement checkMed = con.prepareStatement("select quantity from medicines where id=?");
            checkMed.setInt(1, medId);
            ResultSet medRs = checkMed.executeQuery();
            if(medRs.next()) {
                int available = medRs.getInt("quantity");
                if (available >= reqQty) {
                    PreparedStatement deduct = con.prepareStatement("update medicines set quantity = quantity - ? where id=?;");
                    deduct.setInt(1, reqQty);
                    deduct.setInt(2, medId);
                    deduct.executeUpdate();
                    response.sendRedirect("viewReq.jsp");
                } else {
                    out.println("<p style='color:red;'>Insufficient stock to approve the request.</p>");
                }
            } else {
                out.println("<p style='color:red;'>Invalid medicine ID in medicines table.</p>");
            }
        } else {
            out.println("<p style='color:red;'>Request not found.</p>");
        }
    } else {
        out.println("<p style='color:red;'>Failed to update status.</p>");
    }
} catch (Exception e) {
    e.printStackTrace();
}
%>
</body>
</html>
