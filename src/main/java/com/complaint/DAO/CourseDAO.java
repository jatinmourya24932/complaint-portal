package com.complaint.DAO;

import java.sql.*;
import java.util.*;

import com.complaint.model.Course;

public class CourseDAO {

	public static List<Course> getAllCourses() {
		List<Course> list = new ArrayList<>();
		try {
			Connection con = DB.getConnection();
			PreparedStatement ps = con.prepareStatement("SELECT * FROM course");
			ResultSet rs = ps.executeQuery();

			while (rs.next()) {
				Course c = new Course();
				c.setCourse_id(rs.getInt("course_id"));
				c.setCourse_name(rs.getString("course_name"));
				list.add(c);
			}

		} catch (Exception e) {
			e.printStackTrace();
		}
		return list;
	}
	
}
