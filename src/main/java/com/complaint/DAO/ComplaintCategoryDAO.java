package com.complaint.DAO;

import java.util.List;

import com.complaint.model.ComplaintCategory;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;

public class ComplaintCategoryDAO {
	public static List<ComplaintCategory> getAllCategories() {
		List<ComplaintCategory> list = new ArrayList<>();

		try {
			Connection con = DB.getConnection();
			PreparedStatement ps = con.prepareStatement("SELECT * FROM complaint_category");
			ResultSet rs = ps.executeQuery();

			while (rs.next()) {
				ComplaintCategory c = new ComplaintCategory();
				c.setCategory_id(rs.getInt("category_id"));
				c.setCategory_name(rs.getString("category_name"));
				list.add(c);
			}

		} catch (Exception e) {
			e.printStackTrace();
		}

		return list;
	}
}
