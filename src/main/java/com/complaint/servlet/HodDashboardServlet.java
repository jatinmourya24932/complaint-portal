package com.complaint.servlet;

import java.io.IOException;
import java.util.List;

import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import com.complaint.DAO.ComplaintDAO;
import com.complaint.model.Complaint;


@WebServlet("/HodDashboardServlet")
public class HodDashboardServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);

        // SECURITY CHECK
        if (session == null || session.getAttribute("hod_id") == null) {
            resp.sendRedirect("Login.html?error=unauthorized");
            return;
        }

        // ===========================
        // IMPORTANT → GET HOD BRANCH
        // ===========================
        

        // ===========================
        // LOAD BRANCH-SPECIFIC COMPLAINTS
        // ===========================
        int branchId = (int) session.getAttribute("branch_id");
//        Object bObj = session.getAttribute("branch_id");
//
//        if (bObj == null) {
//            resp.sendRedirect("Login.html?error=session_expired");
//            return;
//        }
//
//        int branchId = (Integer) bObj;


     // complaints list
     List<Complaint> list = ComplaintDAO.getComplaintsForHOD(branchId);
     req.setAttribute("complaints", list);
     

     // branch-wise counts
     req.setAttribute("total", ComplaintDAO.countBranchTotal(branchId));
     req.setAttribute("pending", ComplaintDAO.countBranchPending(branchId));
     req.setAttribute("progress", ComplaintDAO.countBranchProgress(branchId));
     req.setAttribute("resolved", ComplaintDAO.countBranchResolved(branchId));
     
    
        req.getRequestDispatcher("HodDashboard.jsp").forward(req, resp);
       
    }
}


//
//
//package com.complaint.servlet;
//
//import java.io.IOException;
//import java.util.List;
//
//import javax.servlet.*;
//import javax.servlet.annotation.WebServlet;
//import javax.servlet.http.*;
//import com.complaint.DAO.ComplaintDAO;
//import com.complaint.model.Complaint;
//
//
//@WebServlet("/HodDashboardServlet")
//public class HodDashboardServlet extends HttpServlet {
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
//        HttpSession session = req.getSession(false); // IMPORTANT
//
//        // ----- SECURITY CHECK -----
//        if (session == null || session.getAttribute("hod_id") == null) {
//            resp.sendRedirect("Login.html?error=unauthorized");
//           
//            return;
//        }
//
//        // agar HOD login hai toh hi dashboard dikhaao
//        List<Complaint> list = ComplaintDAO.getAllComplaints();
//        req.setAttribute("complaints", list);
//
//        req.setAttribute("total", ComplaintDAO.countTotal());
//        req.setAttribute("pending", ComplaintDAO.countPending());
//        req.setAttribute("progress", ComplaintDAO.countInProgress());
//        req.setAttribute("resolved", ComplaintDAO.countResolved());
//       
//
//        req.getRequestDispatcher("HodDashboard.jsp").forward(req, resp);
//    }
//}
