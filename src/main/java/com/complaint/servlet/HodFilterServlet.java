//package com.complaint.servlet;
//
//import java.io.IOException;
//import java.util.List;
//
//import javax.servlet.*;
//import javax.servlet.annotation.WebServlet;
//import javax.servlet.http.*;
//
//import com.complaint.DAO.ComplaintDAO;
//import com.complaint.model.Complaint;
//
//@WebServlet("/HodFilterServlet")
//public class HodFilterServlet extends HttpServlet {
//
//    /**
//	 * 
//	 */
//	private static final long serialVersionUID = 1L;
//
//	@Override
//    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
//            throws ServletException, IOException {
//
//        HttpSession session = req.getSession(false);
//        if (session == null || session.getAttribute("hod_id") == null) {
//            resp.sendRedirect("Login.html?error=unauthorized");
//            return;
//        }
//
//        int branchId = (Integer) session.getAttribute("branch_id");
//        String statusParam = req.getParameter("status");
//
//        List<Complaint> list;
//
//        if (statusParam.equals("all")) {
//            list = ComplaintDAO.getComplaintsForHOD(branchId);
//        } else {
//            int statusId = Integer.parseInt(statusParam);
//            list = ComplaintDAO.getComplaintsByStatus(branchId, statusId);
//        }
//
//        req.setAttribute("complaints", list);
//
//        req.setAttribute("total", ComplaintDAO.countBranchTotal(branchId));
//        req.setAttribute("pending", ComplaintDAO.countBranchPending(branchId));
//        req.setAttribute("progress", ComplaintDAO.countBranchProgress(branchId));
//        req.setAttribute("resolved", ComplaintDAO.countBranchResolved(branchId));
//
//        req.getRequestDispatcher("HodDashboard.jsp").forward(req, resp);
//    }
//}



package com.complaint.servlet;

import java.io.IOException;
import java.util.List;

import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import com.complaint.DAO.ComplaintDAO;
import com.complaint.model.Complaint;

@WebServlet("/HodFilterServlet")
public class HodFilterServlet extends HttpServlet {

    /**
	 * 
	 */
	private static final long serialVersionUID = 1L;

	protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);

        if (session == null || session.getAttribute("hod_id") == null) {
            resp.sendRedirect("Login.html?error=unauthorized");
            return;
        }

        int branchId = (int) session.getAttribute("branch_id");
        String status = req.getParameter("status");

        List<Complaint> list;
        req.setAttribute("total", ComplaintDAO.countBranchTotal(branchId));
        req.setAttribute("pending", ComplaintDAO.countBranchPending(branchId));
        req.setAttribute("progress", ComplaintDAO.countBranchProgress(branchId));
        req.setAttribute("resolved", ComplaintDAO.countBranchResolved(branchId));

        if (status.equals("all")) {
            list = ComplaintDAO.getComplaintsForHOD(branchId);
        } else {
            int st = Integer.parseInt(status);
            list = ComplaintDAO.getComplaintsByStatus(branchId, st);  // NEW DAO METHOD
        }

        req.setAttribute("complaints", list);
        req.getRequestDispatcher("HodDashboard.jsp").forward(req, resp);
    }
}
