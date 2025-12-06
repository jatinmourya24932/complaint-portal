package com.complaint.DAO;

import java.sql.*;
import java.util.*;
import com.complaint.model.Complaint;
import com.complaint.model.Hod;

public class HodDAO {

    private Connection con;

    public HodDAO(Connection con) {
        this.con = con;
    }
  public static String getHodEmail(int branchId){
  String email = null;
  try{
      Connection con = DB.getConnection();
      PreparedStatement ps = con.prepareStatement(
         "SELECT email FROM hod WHERE branch_id=?"
      );
      ps.setInt(1, branchId);
      ResultSet rs = ps.executeQuery();
      if(rs.next()) email = rs.getString(1);

  }catch(Exception e){ e.printStackTrace(); }
  return email;
}

public static boolean login(String email, String pass){
  try{
      Connection con = DB.getConnection();
      PreparedStatement ps = con.prepareStatement(
         "SELECT * FROM faculty WHERE email=? AND password=?"
      );
      ps.setString(1, email);
      ps.setString(2, pass);
      return ps.executeQuery().next();

  }catch(Exception e){ e.printStackTrace(); }
  return false;
}

    // FETCH complaints based on HOD’s branch
    public List<Complaint> getComplaintsForHOD(int hodBranchId) {
        List<Complaint> list = new ArrayList<>();

        try {
            String q = 
            "SELECT c.*, s.name AS student_name, s.roll_no, " +
            "f.name AS faculty_name " +
            "FROM complaints c " +
            "JOIN students s ON c.student_id = s.student_id " +
            "LEFT JOIN faculty f ON c.faculty_id = f.faculty_id " +
            "WHERE c.branch_id = ?";

            PreparedStatement ps = con.prepareStatement(q);
            ps.setInt(1, hodBranchId);

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                Complaint cm = new Complaint();
                cm.setComplaint_id(rs.getInt("complaint_id"));
                cm.setComplaint_text(rs.getString("complaint_text"));
                cm.setCategory_name(rs.getString("category"));
                cm.setStatus_id(rs.getInt("status_id"));

                // HOD FIELDS
                cm.setHod_status(rs.getString("hod_status"));
                cm.setHod_remarks(rs.getString("hod_remarks"));

                // Student info
                cm.setStudent_name(rs.getString("student_name"));
                cm.setStudent_roll(rs.getString("roll_no"));

                // Faculty 
                cm.setFacultyName(rs.getString("faculty_name"));

                list.add(cm);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }

    // UPDATE HOD STATUS
    public boolean updateHODStatus(int complaintId, String action, String remarks) {
        boolean f = false;
        try {
            String q = "UPDATE complaints SET hod_status=?, hod_remarks=? WHERE complaint_id=?";
            PreparedStatement ps = con.prepareStatement(q);

            ps.setString(1, action);
            ps.setString(2, remarks);
            ps.setInt(3, complaintId);

            if (ps.executeUpdate() == 1) f = true;

        } catch (Exception e) {
            e.printStackTrace();
        }
        return f;
    }
    public static Hod getHodDetailsByEmail(String email) {
        Hod hod = null;
        try {
            Connection con = DB.getConnection();
            PreparedStatement ps = con.prepareStatement(
                "SELECT * FROM faculty WHERE email=? AND is_hod=1"
            );
            ps.setString(1, email);

            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
            		System.out.println("branchid"+rs.getInt("branch_id"));
                hod = new Hod();
                hod.setHod_id(rs.getInt("faculty_id"));
                hod.setEmail(rs.getString("email"));
                hod.setName(rs.getString("name"));
                hod.setBranch_id(rs.getInt("branch_id"));   // MOST IMPORTANT
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return hod;
    }


}

//package com.complaint.DAO;
//
//import java.sql.Connection;
//import java.sql.PreparedStatement;
//import java.sql.ResultSet;
//
//public class HodDAO {
//
//    public static String getHodEmail(int branchId){
//        String email = null;
//        try{
//            Connection con = DB.getConnection();
//            PreparedStatement ps = con.prepareStatement(
//               "SELECT email FROM hod WHERE branch_id=?"
//            );
//            ps.setInt(1, branchId);
//            ResultSet rs = ps.executeQuery();
//            if(rs.next()) email = rs.getString(1);
//
//        }catch(Exception e){ e.printStackTrace(); }
//        return email;
//    }
//
//    public static boolean login(String email, String pass){
//        try{
//            Connection con = DB.getConnection();
//            PreparedStatement ps = con.prepareStatement(
//               "SELECT * FROM hod WHERE email=? AND password=?"
//            );
//            ps.setString(1, email);
//            ps.setString(2, pass);
//            return ps.executeQuery().next();
//
//        }catch(Exception e){ e.printStackTrace(); }
//        return false;
//    }
//}
//
