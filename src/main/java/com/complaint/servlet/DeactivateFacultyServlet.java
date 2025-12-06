package com.complaint.servlet;

import java.io.IOException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.complaint.DAO.FacultyDAO;

/**
 * Servlet implementation class DeactivateFacultyServlet
 */
@WebServlet("/DeactivateFacultyServlet")
public class DeactivateFacultyServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
	 protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws IOException {
	        int id = Integer.parseInt(req.getParameter("id"));
	        FacultyDAO.deactivateFaculty(id);
	        resp.sendRedirect("AdminFaculty.jsp");
	    }
}
