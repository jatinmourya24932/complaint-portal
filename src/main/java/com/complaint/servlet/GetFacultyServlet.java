package com.complaint.servlet;

import com.complaint.DAO.FacultyDAO;
import com.complaint.model.Faculty;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.*;
import java.util.*;

/**
 * Servlet implementation class GetFacultyServlet
 */
@WebServlet("/GetFacultyServlet")
public class GetFacultyServlet extends HttpServlet {
  /**
	 * 
	 */
	private static final long serialVersionUID = 1L;

  protected void doGet(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
    String bid = req.getParameter("branchId");
    if(bid==null || bid.trim().isEmpty()){ res.setStatus(400); res.getWriter().println("Missing branchId"); return; }
    int branchId = Integer.parseInt(bid);
    List<Faculty> list = FacultyDAO.getFacultyByBranch(branchId);

    res.setContentType("application/json;charset=UTF-8");
    PrintWriter out = res.getWriter();
    out.print("[");
    for(int i=0;i<list.size();i++){
      Faculty f = list.get(i);
      out.print("{\"id\":" + f.getFaculty_id() + ",\"name\":\"" + escapeJson(f.getName()) + "\"}");
      if(i < list.size()-1) out.print(",");
    }
    out.print("]");
    out.flush();
    out.close();
  }

  private String escapeJson(String s){ if(s==null) return ""; return s.replace("\"","\\\""); }
}
