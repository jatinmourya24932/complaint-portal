package com.complaint.servlet;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import com.complaint.DAO.HodDAO;
import com.complaint.model.Hod;

@WebServlet("/HodLoginServlet")
public class HodLoginServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String email = req.getParameter("email");
        String password = req.getParameter("password");
        System.out.println("hii hod login servlet");

        // Step-1: login verify (true/false)
        boolean ok = HodDAO.login(email, password);

        if (!ok) {
            resp.sendRedirect("HodLogin.jsp?error=invalid");
            return;
        }

        // Step-2: get full HOD details (id, branch_id, name, email)
        Hod hod = HodDAO.getHodDetailsByEmail(email);

        if (hod == null) {
            resp.sendRedirect("HodLogin.jsp?error=notfound");
            return;
        }

        // Step-3: create session
        HttpSession session = req.getSession();
        session.setAttribute("hod_id", hod.getHod_id());
        session.setAttribute("branch_id", hod.getBranch_id());
        session.setAttribute("hod_name", hod.getName());
        session.setAttribute("hod_email", hod.getEmail());

        // Step-4: redirect to dashboard
        resp.sendRedirect("HodDashboardServlet");
    }
}
