package com.complaint.servlet;

import com.complaint.DAO.SemesterDAO;
import com.complaint.model.Semester;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.*;
import java.util.*;

/**
 * Servlet implementation class GetSemesterServlet
 */
@WebServlet("/GetSemesterServlet")
public class GetSemesterServlet extends HttpServlet {
  /**
	 * 
	 */
	private static final long serialVersionUID = 1L;

  protected void doGet(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
    String cid = req.getParameter("courseId");
    if(cid==null || cid.trim().isEmpty()){ res.setStatus(400); res.getWriter().println("Missing courseId"); return; }
    int courseId = Integer.parseInt(cid);
    List<Semester> list = SemesterDAO.getSemByCourse(courseId);

    res.setContentType("application/json;charset=UTF-8");
    PrintWriter out = res.getWriter();
    out.print("[");
    for(int i=0;i<list.size();i++){
      Semester s = list.get(i);
      // ensure sem is output as string or number consistently
      out.print("{\"id\":" + s.getSem_id() + ",\"sem\":\"" + s.getSem_number() + "\"}");
      if(i < list.size()-1) out.print(",");
    }
    out.print("]");
    out.flush();
    out.close();
  }
}
