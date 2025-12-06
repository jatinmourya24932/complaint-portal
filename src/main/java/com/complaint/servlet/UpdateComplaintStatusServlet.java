package com.complaint.servlet;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import com.complaint.DAO.DB;
import com.complaint.util.SendEmail;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

@WebServlet("/UpdateComplaintStatusServlet")
public class UpdateComplaintStatusServlet extends HttpServlet {

    /**
	 * 
	 */
	private static final long serialVersionUID = 1L;

	@Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);

        if (session == null || session.getAttribute("hod_id") == null) {
            resp.sendRedirect("Login.html?error=noHODSession");
            return;
        }

        int id = Integer.parseInt(req.getParameter("id"));
        int status = Integer.parseInt(req.getParameter("status"));
        String remarks = req.getParameter("remarks");

        try (Connection con = DB.getConnection()) {

            PreparedStatement ps = con.prepareStatement(
                "UPDATE complaint SET status_id=?, hod_status=?, hod_remarks=? WHERE complaint_id=?"
            );
         

            // status_id → numeric status
            ps.setInt(1, status);

            // hod_status → readable text
            String actionText =
                (status == 1) ? "Pending" :
                (status == 2) ? "In Progress" :
                (status == 3) ? "Resolved" :
                "Rejected";

            ps.setString(2, actionText);
            ps.setString(3, remarks);
            ps.setInt(4, id);

            ps.executeUpdate();
         // --- NEW EMAIL CODE STARTS ---

            // 1. Fetch faculty email
            PreparedStatement ps2 = con.prepareStatement(
                "SELECT f.email FROM faculty f JOIN complaint c ON f.faculty_id = c.faculty_id WHERE c.complaint_id=?"
            );
            ps2.setInt(1, id);
            ResultSet rs = ps2.executeQuery();

            String facultyEmail = null;
            if (rs.next()) {
                facultyEmail = rs.getString("email");
            }

            // 2. Send email using your existing email system
            if (facultyEmail != null) {
                String subject = "Complaint Status Updated (ID: " + id + ")";
                String msg = "Complaint ID: " + id +
                             "\nNew Status: " + actionText +
                             "\nRemarks: " + remarks +
                             "\nUpdated by HOD.\n\nPlease check your faculty dashboard.";

                SendEmail.sendEmail(facultyEmail, subject, msg);  // <-- your existing email method
            }

            // --- NEW EMAIL CODE ENDS ---

        } catch (Exception ex) {
            ex.printStackTrace();
        }

        resp.sendRedirect("HodDashboardServlet");
    }
}
