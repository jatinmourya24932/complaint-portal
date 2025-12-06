package com.complaint.servlet;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import com.complaint.DAO.DB;

@WebServlet("/LoginServlet")
public class LoginServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String role = req.getParameter("role");
        String username = req.getParameter("username");
        String password = req.getParameter("password");
       

        HttpSession session = req.getSession(); // create session

        try (Connection con = DB.getConnection()) {

            switch (role) {

                // ============================
                // STUDENT LOGIN
                // ============================
                case "student":

                    PreparedStatement ps1 = con.prepareStatement(
                        "SELECT * FROM student WHERE roll_no=? AND password=?"
                    );
                    ps1.setString(1, username);
                    ps1.setString(2, password);

                    ResultSet rs1 = ps1.executeQuery();

                    if (rs1.next()) {
                        session.setAttribute("student_id", rs1.getInt("student_id"));
                        session.setAttribute("student_name", rs1.getString("name"));
                        session.setAttribute("branch_id", rs1.getInt("branch_id")); // optional
                        resp.sendRedirect("StudentDashboardServlet");
                    } else {
                    	
                        resp.sendRedirect("Login.html?error=student");
                    }
                    break;

                // ============================
                // HOD LOGIN
                // ============================
                case "hod":

                    PreparedStatement ps2 = con.prepareStatement(
                        "SELECT * FROM faculty WHERE email=? AND password=? AND is_hod=1"
                    );
                    ps2.setString(1, username);
                    ps2.setString(2, password);
                   

                    ResultSet rs2 = ps2.executeQuery();

                    if (rs2.next()) {
                        session.setAttribute("hod_id", rs2.getInt("faculty_id"));
                        session.setAttribute("hod_name", rs2.getString("name"));
                        session.setAttribute("hod_email", rs2.getString("email"));
                        System.out.println("loginservlet data access");
                        // MOST IMPORTANT FIX
                        session.setAttribute("branch_id", rs2.getInt("branch_id"));
                        
                        resp.sendRedirect("HodDashboardServlet");
                        

                    } else {
                        resp.sendRedirect("Login.html?error=hod");
                    }
                    break;

                // ============================
                // ADMIN LOGIN
                // ============================
                case "admin":

                    PreparedStatement ps3 = con.prepareStatement(
                        "SELECT * FROM admin WHERE username=? AND password=?"
                    );
                    ps3.setString(1, username);
                    ps3.setString(2, password);

                    ResultSet rs3 = ps3.executeQuery();

                    if (rs3.next()) {
                        session.setAttribute("admin_id", rs3.getInt("admin_id"));
                        session.setAttribute("admin_name", rs3.getString("username"));
                        resp.sendRedirect("AdminDashboard.jsp");
                    } else {
                        resp.sendRedirect("Login.html?error=admin");
                    }
                    break;

                // ============================
                // FALLBACK
                // ============================
                default:
                    resp.sendRedirect("Login.html?error=invalidRole");
            }

        } catch (Exception e) {
            e.printStackTrace();
            resp.sendRedirect("Login.html?error=server");
        }
    }
}


//package com.complaint.servlet;
//
//import java.io.IOError;
//import java.io.IOException;
//import java.sql.Connection;
//import java.sql.PreparedStatement;
//import java.sql.ResultSet;
//
//import javax.servlet.ServletException;
//import javax.servlet.annotation.WebServlet;
//import javax.servlet.http.HttpServlet;
//import javax.servlet.http.HttpServletRequest;
//import javax.servlet.http.HttpServletResponse;
//import javax.servlet.http.HttpSession;
//
//import com.complaint.DAO.DB;
//
//@WebServlet("/LoginServlet")
//public class LoginServlet extends HttpServlet {
//
//    /**
//	 * 
//	 */
//	private static final long serialVersionUID = 1L;
//
//	protected void doPost(HttpServletRequest req, HttpServletResponse resp)
//            throws ServletException, IOError, IOException {
//
//        String role = req.getParameter("role");
//        String username = req.getParameter("username");
//        String password = req.getParameter("password");
//
//        HttpSession session = req.getSession(); // always create
//
//        try (Connection con = DB.getConnection()) {
//
//            switch(role) {
//
//                case "student":
//                    PreparedStatement ps1 = con.prepareStatement(
//                        "SELECT * FROM student WHERE roll_no=? AND password=?"
//                    );
//                    ps1.setString(1, username);
//                    ps1.setString(2, password);
//
//                    ResultSet rs1 = ps1.executeQuery();
//
//                    if(rs1.next()) {
//                        session.setAttribute("student_id", rs1.getInt("student_id"));
//                        session.setAttribute("student_name", rs1.getString("name"));
//                        resp.sendRedirect("StudentDashboardServlet");
//                    } else {
//                        resp.sendRedirect("Login.html?error=student");
//                    }
//                    break;
//
//                case "hod":
//                    PreparedStatement ps2 = con.prepareStatement(
//                        "SELECT * FROM faculty WHERE email=? AND password=? AND is_hod=1"
//                    );
//                    ps2.setString(1, username);
//                    ps2.setString(2, password);
//
//                    ResultSet rs2 = ps2.executeQuery();
//
//                    if(rs2.next()) {
//                        session.setAttribute("hod_id", rs2.getInt("faculty_id"));
//                        session.setAttribute("hod_name", rs2.getString("name"));
//
//                        resp.sendRedirect("HodDashboardServlet");
//                    } else {
//                        resp.sendRedirect("Login.html?error=hod");
//                    }
//                    break;
//
//                case "admin":
//                    PreparedStatement ps3 = con.prepareStatement(
//                        "SELECT * FROM admin WHERE username=? AND password=?"
//                    );
//                    ps3.setString(1, username);
//                    ps3.setString(2, password);
//
//                    ResultSet rs3 = ps3.executeQuery();
//
//                    if(rs3.next()) {
//                        session.setAttribute("admin_id", rs3.getInt("admin_id"));
//                        session.setAttribute("admin_name", rs3.getString("username"));
//                        resp.sendRedirect("AdminDashboard.jsp");
//                    } else {
//                        resp.sendRedirect("Login.html?error=admin");
//                    }
//                    break;
//
//                default:
//                    resp.sendRedirect("Login.html?error=invalidRole");
//            }
//
//        } catch (Exception ex) {
//            ex.printStackTrace();
//            resp.sendRedirect("Login.html?error=server");
//        }
//    }
//}
