package com.complaint.servlet;

import com.complaint.DAO.AdminDAO;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet("/AdminDashboard")
public class AdminDashboardServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        // AUTH: require admin session
        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("admin_id") == null) {
            resp.sendRedirect("Login.html?authError=1");
            return;
        }

        // Read filters from query params (simple)
        String statusParam = req.getParameter("status");   // e.g. "1"
        String branchParam = req.getParameter("branch");   // e.g. "2"
        String semParam = req.getParameter("sem");         // e.g. "3"
        String search = req.getParameter("q");             // free text

        Integer statusId = (statusParam != null && !statusParam.isEmpty()) ? Integer.valueOf(statusParam) : null;
        Integer branchId = (branchParam != null && !branchParam.isEmpty()) ? Integer.valueOf(branchParam) : null;
        Integer semId = (semParam != null && !semParam.isEmpty()) ? Integer.valueOf(semParam) : null;

        // pagination: simple
        int page = 1;
        try { page = Integer.parseInt(req.getParameter("page")); } catch (Exception ignored) {}
        if (page < 1) page = 1;
        int limit = 25;
        int offset = (page - 1) * limit;

        // counts
        int totalStudents = AdminDAO.countTotalStudents();
        int totalFaculty = AdminDAO.countTotalFaculty();
        int totalComplaints = AdminDAO.countTotalComplaints();
        int pending = AdminDAO.countByStatus(1);
        int inProgress = AdminDAO.countByStatus(2);
        int resolved = AdminDAO.countByStatus(3);

        // complaints list
        List<AdminDAO.ComplaintView> complaints = AdminDAO.getComplaints(statusId, branchId, semId, search, limit, offset);

        // set attributes
        req.setAttribute("totalStudents", totalStudents);
        req.setAttribute("totalFaculty", totalFaculty);
        req.setAttribute("totalComplaints", totalComplaints);
        req.setAttribute("pendingComplaints", pending);
        req.setAttribute("inProgressComplaints", inProgress);
        req.setAttribute("resolvedComplaints", resolved);

        req.setAttribute("complaints", complaints);
        req.setAttribute("page", page);

        // forward to JSP (place the JSP at webApps/AdminDashboard.jsp or under WEB-INF/views)
        req.getRequestDispatcher("/AdminDashboard.jsp").forward(req, resp);
    }

    // POST optionally used for filters (form submits POST) - redirect to GET with query
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        // read posted filters and redirect to GET with query params
        String status = req.getParameter("status");
        String branch = req.getParameter("branch");
        String sem = req.getParameter("sem");
        String q = req.getParameter("q");

        StringBuilder lok = new StringBuilder("AdminDashboard");
        boolean first = true;
        if (status != null && !status.isEmpty()) { lok.append(first ? "?" : "&").append("status=").append(status); first = false; }
        if (branch != null && !branch.isEmpty()) { lok.append(first ? "?" : "&").append("branch=").append(branch); first = false; }
        if (sem != null && !sem.isEmpty()) { lok.append(first ? "?" : "&").append("sem=").append(sem); first = false; }
        if (q != null && !q.isEmpty()) { lok.append(first ? "?" : "&").append("q=").append(java.net.URLEncoder.encode(q, "UTF-8")); }

        resp.sendRedirect(lok.toString());
    }
}
