package com.complaint.servlet;

import java.io.IOException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.complaint.DAO.FacultyDAO;
import com.complaint.model.Faculty;

@WebServlet("/AddFacultyServlet")
public class AddFacultyServlet extends HttpServlet {

    /**
	 * 
	 */
	private static final long serialVersionUID = 1L;

	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        Faculty f = new Faculty();
        f.setName(req.getParameter("name"));
        f.setEmail(req.getParameter("email"));
        f.setPassword(req.getParameter("password"));
        f.setBranch_id(Integer.parseInt(req.getParameter("branch_id")));
        f.setIs_hod(req.getParameter("is_hod") != null ? 1 : 0);

        FacultyDAO.addFaculty(f);
        resp.sendRedirect("AdminFaculty.jsp");
    }
}
