package com.eldermeds;

import java.io.*;
import java.sql.*;
import javax.servlet.*;
import javax.servlet.http.*;

/**
 * Servlet implementation class DisplayImage
 */
public class DisplayImage extends HttpServlet {
	private static final long serialVersionUID = 1L;

    /**
     * @see HttpServlet#HttpServlet()
     */
    public DisplayImage() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */

	    protected void doGet(HttpServletRequest request, HttpServletResponse response)
	            throws ServletException, IOException {

	        int id = Integer.parseInt(request.getParameter("id"));
	        
	        try {
	        	System.out.println("DisplayImage Servlet Called");
	            Connection con = Dbconnection.connect();
	            PreparedStatement ps = con.prepareStatement("SELECT medicineImage FROM medicinesnew WHERE id = ?");
	            ps.setInt(1, id);
	            ResultSet rs = ps.executeQuery();

	            if (rs.next()) {
	                response.setContentType("image/jpeg"); // Change if you allow PNG
	                InputStream is = rs.getBinaryStream("medicineImage");

	                OutputStream os = response.getOutputStream();
	                byte[] buffer = new byte[4096];
	                int bytesRead;

	                while ((bytesRead = is.read(buffer)) != -1) {
	                    os.write(buffer, 0, bytesRead);
	                }

	                is.close();
	                os.close();
	            }
	        } catch (Exception e) {
	            e.printStackTrace();
	        }
	    }
	

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		doGet(request, response);
	}

}
