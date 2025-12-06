package com.complaint.servlet;

import java.io.IOException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.complaint.DAO.FacultyDAO;

/**
 * Servlet implementation class toggleHODServlet
 */
       
	@WebServlet("/ToggleHODServlet")
	public class ToggleHODServlet extends HttpServlet {
		private static final long serialVersionUID = 1L;
	    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws IOException {
	        int id = Integer.parseInt(req.getParameter("id"));
	        int make = Integer.parseInt(req.getParameter("makeHOD"));
	        FacultyDAO.toggleHOD(id, make);
	        resp.sendRedirect("AdminFaculty.jsp");
	    }
	}


