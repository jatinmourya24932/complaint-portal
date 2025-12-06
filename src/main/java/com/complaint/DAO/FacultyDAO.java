package com.complaint.DAO;

import java.sql.*;
import java.util.*;

import com.complaint.model.Faculty;

public class FacultyDAO {

	public static List<Faculty> getFacultyByBranch(int branchId) {
		List<Faculty> list = new ArrayList<>();
		try {
			Connection con = DB.getConnection();
			PreparedStatement ps = con
					.prepareStatement("SELECT faculty_id, name, branch_id FROM faculty WHERE branch_id=?");

			ps.setInt(1, branchId);
			ResultSet rs = ps.executeQuery();

			while (rs.next()) {
				Faculty f = new Faculty();
				f.setFaculty_id(rs.getInt("faculty_id"));
				f.setName(rs.getString("name"));
				f.setBranch_id(rs.getInt("branch_id"));
				list.add(f);
			}
		} catch (Exception e) {
			e.printStackTrace();
		}
		return list;
	}
	public static List<Faculty> getAllFaculty() {
	    List<Faculty> list = new ArrayList<>();
	    try {
	        Connection con = DB.getConnection();

	        String sql = "SELECT f.*, b.branch_name FROM faculty f "
	                   + "LEFT JOIN branch b ON f.branch_id=b.branch_id";
	        
	        PreparedStatement ps = con.prepareStatement(sql);
	        ResultSet rs = ps.executeQuery();

	        while (rs.next()) {
	            Faculty f = new Faculty();
	            f.setFaculty_id(rs.getInt("faculty_id"));
	            f.setName(rs.getString("name"));
	            f.setBranch_id(rs.getInt("branch_id"));
	            f.setBranch_name(rs.getString("branch_name"));
	            f.setEmail(rs.getString("email"));
	            f.setIs_hod(rs.getInt("is_hod"));
	            f.setActive(rs.getInt("active"));

	            list.add(f);
	        }

	    } catch (Exception e) { e.printStackTrace(); }

	    return list;
	}

//	public static List<Faculty> getAllFaculty() {
//		List<Faculty> list = new ArrayList<>();
//		try {
//			Connection con = DB.getConnection();
//			PreparedStatement ps = con.prepareStatement("SELECT * FROM faculty");
//			ResultSet rs = ps.executeQuery();
//
//			while (rs.next()) {
//				Faculty f = new Faculty();
//				f.setFaculty_id(rs.getInt("faculty_id"));
//				f.setName(rs.getString("name"));
//				f.setBranch_id(rs.getInt("branch_id"));
//				f.setEmail(rs.getString("email"));
//				list.add(f);
//				System.out.println(rs);
//			}
//		} catch (Exception e) {
//			e.printStackTrace();
//		}
//		return list;
//	}
	public static String getFacultyEmail(int facultyId) {
	    String email = null;
	    try {
	        Connection con = DB.getConnection();
	        PreparedStatement ps = con.prepareStatement("SELECT email FROM faculty WHERE faculty_id=?");
	        ps.setInt(1, facultyId);
	        ResultSet rs = ps.executeQuery();

	        if (rs.next()) {
	            email = rs.getString("email");
	        }
	    } catch (Exception e) {
	        e.printStackTrace();
	    }
	    return email;
	}
    public static int addFaculty(Faculty f) {
        int status = 0;
        try {
            Connection con = DB.getConnection();
            String sql = "INSERT INTO faculty(name,email,password,branch_id,is_hod,active) VALUES(?,?,?,?,?,1)";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, f.getName());
            ps.setString(2, f.getEmail());
            ps.setString(3, f.getPassword()); 
            ps.setInt(4, f.getBranch_id());
            ps.setInt(5, f.getIs_hod());
            status = ps.executeUpdate();
        } catch (Exception e) { e.printStackTrace(); }
        return status;
    }

    public static int deactivateFaculty(int id) {
        int status = 0;
        try {
            Connection con = DB.getConnection();
            String sql = "UPDATE faculty SET active = 0 WHERE faculty_id = ?";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, id);
            status = ps.executeUpdate();
        } catch (Exception e) { e.printStackTrace(); }
        return status;
    }

    public static int toggleHOD(int facultyId, int newHODState) {
        int status = 0;
        try {
            Connection con = DB.getConnection();
            String sql = "UPDATE faculty SET is_hod = ? WHERE faculty_id = ?";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, newHODState);
            ps.setInt(2, facultyId);
            status = ps.executeUpdate();
        } catch (Exception e) { e.printStackTrace(); }
        return status;
    }

}