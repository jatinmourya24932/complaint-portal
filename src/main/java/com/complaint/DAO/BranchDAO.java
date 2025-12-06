package com.complaint.DAO;

import java.sql.*;
import java.util.*;

import com.complaint.model.Branch;

public class BranchDAO {

	public static List<Branch> getBranchesByCourse(int courseId) {
		List<Branch> list = new ArrayList<>();
		try {
			Connection con = DB.getConnection();
			PreparedStatement ps = con.prepareStatement("SELECT * FROM branch WHERE course_id=?");
			ps.setInt(1, courseId);
			ResultSet rs = ps.executeQuery();

			while (rs.next()) {
				Branch b = new Branch();
				b.setBranch_id(rs.getInt("branch_id"));
				b.setBranch_name(rs.getString("branch_name"));
				b.setCourse_id(rs.getInt("course_id"));
				list.add(b);
			}
		} catch (Exception e) {
			e.printStackTrace();
		}
		return list;
	}

	public static List<Branch> getAllBranches() {
		List<Branch> list = new ArrayList<>();
		try {
			Connection con = DB.getConnection();
			PreparedStatement ps = con.prepareStatement("SELECT * FROM branch");
			ResultSet rs = ps.executeQuery();

			while (rs.next()) {
				Branch b = new Branch();
				b.setBranch_id(rs.getInt("branch_id"));
				b.setBranch_name(rs.getString("branch_name"));
				b.setCourse_id(rs.getInt("course_id"));
				list.add(b);
			}
		} catch (Exception e) {
			e.printStackTrace();
		}
		return list;
	}
}