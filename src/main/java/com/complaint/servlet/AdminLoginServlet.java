package com.complaint.servlet;

import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.*;
import com.complaint.DAO.DB;


@WebServlet("/AdminLoginServlet")
public class AdminLoginServlet extends HttpServlet {

    /**
	 * 
	 */
	private static final long serialVersionUID = 1L;

	@Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
   
    	

        String username = req.getParameter("username");
        String password = req.getParameter("password");

        Connection con = null;
        HttpSession session = req.getSession();

        try {
            con = DB.getConnection();

            PreparedStatement ps = con.prepareStatement(
                "SELECT * FROM admin WHERE username = ? AND password = ?"
            );
            ps.setString(1, username.trim());
            ps.setString(2, password.trim());

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {

                // SESSION SET
                session.setAttribute("admin_id", rs.getInt("admin_id"));
                session.setAttribute("admin_name", rs.getString("full_name"));
                session.setAttribute("admin_role", rs.getString("role"));
                session.setAttribute("isLoggedIn", true);

                // REDIRECT
                resp.sendRedirect("AdminDashboardServlet");
                return;
            }

            // Invalid login → go back
            resp.sendRedirect("login.jsp?error=invalidAdmin");

        } catch (Exception e) {
            e.printStackTrace();
            resp.sendRedirect("login.jsp?error=server");
        }
    }
}
