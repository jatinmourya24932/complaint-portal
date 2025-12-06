package com.complaint.servlet;

import com.complaint.DAO.ComplaintCategoryDAO;
import com.complaint.model.ComplaintCategory;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.*;
import java.util.*;

/**
 * Servlet implementation class GetCategoryServlet
 */
@WebServlet("/GetCategoryServlet")
public class GetCategoryServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
	  protected void doGet(HttpServletRequest req, HttpServletResponse res)
	            throws ServletException, IOException {

	        List<ComplaintCategory> list = ComplaintCategoryDAO.getAllCategories();

	        res.setContentType("application/json");
	        PrintWriter out = res.getWriter();

	        out.print("[");
	        for(int i=0; i < list.size(); i++){
	            ComplaintCategory c = list.get(i);
	            out.print("{\"id\":"+c.getCategory_id()+",\"name\":\""+c.getCategory_name()+"\"}");
	            if(i < list.size() - 1) out.print(",");
	        }
	        out.print("]");
	    }
	}