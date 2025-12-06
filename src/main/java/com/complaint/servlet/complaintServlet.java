package com.complaint.servlet;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.complaint.util.SendEmail;
import com.complaint.DAO.ComplaintDAO;
import com.complaint.DAO.FacultyDAO;
import com.complaint.DAO.HodDAO;
import com.complaint.model.Complaint;


@WebServlet("/complaintServlet")
public class complaintServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {

        String roll = req.getParameter("Roll");

        int studentId = ComplaintDAO.getStudentId(roll);
        if (studentId == 0) {
            req.setAttribute("msg", "Invalid Roll Number! Student not found.");
            req.getRequestDispatcher("complaint.jsp").forward(req, res);
            return;
        }

        int facultyId = Integer.parseInt(req.getParameter("faculty"));
        int courseId = Integer.parseInt(req.getParameter("Course"));
        int branchId = Integer.parseInt(req.getParameter("Branch"));
        //String branchname = req.getParameter("Branch");
        int semId = Integer.parseInt(req.getParameter("Semester"));
        String category = req.getParameter("Category");
        String text = req.getParameter("ComplaintText");
        boolean isAnonymous = req.getParameter("anonymous") != null;

        String tracking = "CMP-" + System.currentTimeMillis();

        Complaint c = new Complaint();
        c.setStudent_id(studentId);
        c.setFaculty_id(facultyId);
        c.setCourse_id(courseId);
        c.setBranch_id(branchId);
       // c.setBranch_name(branchname); //added new thing
        c.setSem_id(semId);
        c.setCategory_name(category);
        c.setComplaint_text(text);
        c.setAnonymous(isAnonymous);
        c.setTracking_id(tracking);

       int status = ComplaintDAO.saveComplaint(c);

        if (status==1) {

            // ✔ Faculty email from DB
            String facultyEmail = FacultyDAO.getFacultyEmail(facultyId);
            String HodEmail = HodDAO.getHodEmail(branchId);

            // ✔ Prepare content
            String subject = "New Complaint Received - " + tracking;
//            String body = "A new complaint has been submitted.\n\n"
//                    + "Tracking ID: " + tracking + "\n"
            String body = "Dear Faculty Member,\n\n"
            	    + "We would like to inform you that a new complaint has been submitted through the Complaint Portal.\n\n"
            	    + "Complaint Details:\n"
            	    + "------------------\n"
            	    + "Complaint: " + text + "\n\n"
            	    + "This notification has been generated automatically by the system. Please review the complaint at your convenience.\n\n"
            	    + "Thank you,\n"
            	    + "Complaint Portal Team\n"
            	    + "SDITS Compliant Box";
//                    + "Complaint: " + text + "\n";
            		SendEmail.sendEmail(facultyEmail,subject,body);
            		SendEmail.sendEmail(
            			    HodEmail,
            			    "New Complaint Filed in Your Department",
            			    "Student Roll: " + roll + 
            			    "\nComplaint: " + text +
            			    "\nTracking ID: " + tracking
            			);
            		
            

            req.setAttribute("msg", "Complaint Submitted! Tracking ID: " + tracking);

        } else {
            req.setAttribute("msg", "Error submitting complaint!");
        }

        req.getRequestDispatcher("Tracking.jsp").forward(req, res);
    }
}
