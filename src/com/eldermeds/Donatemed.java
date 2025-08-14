package com.eldermeds;


import java.io.*;
import java.sql.*;

import javax.servlet.http.*;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.annotation.MultipartConfig;

@MultipartConfig   // <-- this is necessary for file upload!
/**
 * Servlet implementation class Donatemed
 */
public class Donatemed extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public Donatemed() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		response.getWriter().append("Served at: ").append(request.getContextPath());
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		String med = request.getParameter("med");
        String qua = request.getParameter("qua");
        String exp = request.getParameter("exp");
        String don = request.getParameter("don");
        Part filePart = request.getPart("image"); /* to  get image from form */

        response.setContentType("text/html");
        PrintWriter out = response.getWriter(); /* to print in html page  */
        System.out.println("File Part: " + filePart);
        System.out.println("File Size: " + filePart.getSize());

        if (med == null || qua == null || exp == null || don == null || filePart == null || filePart.getSize() == 0) {
            System.out.println("File Part: " + filePart);
            System.out.println("File Size: " + filePart.getSize());
        	out.println("<script>alert('All fields are required!')</script>");
            return;
        }

        try {
            InputStream inputStream = filePart.getInputStream(); /*it gets raw binary data as input stream because the string 
            can't store it so we need read binary data one byte at a time (or in chunks). */
            int did = Getset.getId();
            int quantity = Integer.parseInt(qua);
            java.sql.Date expiryDate = java.sql.Date.valueOf(exp);
            java.sql.Date donationDate = java.sql.Date.valueOf(don);
            int id=0;
            Connection con = Dbconnection.connect();
            PreparedStatement ps = con.prepareStatement("INSERT INTO medicinesnew  VALUES (?, ?, ?, ?, ?, ?,?)");
            ps.setInt(1, id);
            ps.setInt(2, did);
            ps.setString(3, med);
            ps.setInt(4, quantity);
            ps.setDate(5, expiryDate);
            ps.setDate(6, donationDate);
            ps.setBinaryStream(7, inputStream, (int) filePart.getSize()); /* index then what we want to upload and its size */
            int result = ps.executeUpdate();
            if (result > 0) {
                out.println("<script>alert('Medicine donated successfully!')</script>");
            } else {
                out.println("<script>alert('Failed to donate.')</script>");
            }
        } catch (Exception e) {
            e.printStackTrace(out);
        }
        
    }
		

}
