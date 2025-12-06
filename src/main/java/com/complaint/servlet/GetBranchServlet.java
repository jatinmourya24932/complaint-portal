package com.complaint.servlet;

import com.complaint.DAO.BranchDAO;
import com.complaint.model.Branch;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.*;
import java.util.*;

/**
 * Servlet implementation class GetBranchServlet
 */
@WebServlet("/GetBranches")
public class GetBranchServlet extends HttpServlet {
  /**
	 * 
	 */
	private static final long serialVersionUID = 1L;

  protected void doGet(HttpServletRequest req, HttpServletResponse res)
      throws ServletException, IOException {
    String cid = req.getParameter("courseId");
    if(cid == null || cid.trim().isEmpty()){
      res.setStatus(HttpServletResponse.SC_BAD_REQUEST);
      res.getWriter().println("Missing parameter: courseId");
      return;
    }
    int courseId = Integer.parseInt(cid);
    List<Branch> list = BranchDAO.getBranchesByCourse(courseId);

    res.setContentType("application/json;charset=UTF-8");
    PrintWriter out = res.getWriter();
    out.print("[");
    for(int i=0;i<list.size();i++){
      Branch b = list.get(i);
      out.print("{\"id\":" + b.getBranch_id() + ",\"name\":\"" + escapeJson(b.getBranch_name()) + "\"}");
      if(i < list.size()-1) out.print(",");
    }
    out.print("]");
    out.flush();
    out.close();
  }

  // tiny helper: escape quotes if needed
  private String escapeJson(String s){
    if(s==null) return "";
    return s.replace("\"","\\\"");
  }
}
