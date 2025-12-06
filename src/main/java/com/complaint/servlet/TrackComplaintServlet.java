package com.complaint.servlet;

import com.complaint.DAO.ComplaintDAO;
import com.complaint.model.Complaint;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/TrackComplaint")
public class TrackComplaintServlet extends HttpServlet {

    /**
	 * 
	 */
	private static final long serialVersionUID = 1L;

	protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        String tracking = req.getParameter("tracking");

        Complaint c = ComplaintDAO.getComplaintByTracking(tracking);

        if(c == null){
            req.setAttribute("msg", "Invalid Tracking ID. No complaint found.");
        } else {
            String result =
                    "<b>Tracking ID:</b> " + c.getTracking_id() + "<br>" +
                    "<b>Status:</b> " + c.getStatus() + "<br>" +
                    "<b>Complaint:</b> " + c.getComplaint_text() + "<br>" +
                    "<b>Faculty ID:</b> " + c.getFaculty_id();
            req.setAttribute("msg", result);
        }

        req.getRequestDispatcher("Tracking.jsp").forward(req, res);
    }
}
