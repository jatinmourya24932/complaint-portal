package com.complaint.DAO;

import java.sql.*;
import java.util.*;

import com.complaint.model.Semester;

public class SemesterDAO {

	public static List<Semester> getSemByCourse(int courseId) {
	    List<Semester> list = new ArrayList<>();
	    try {
	        Connection con = DB.getConnection();
	        PreparedStatement ps = con.prepareStatement(
	            "SELECT sem_id, sem_number, course_id FROM semester WHERE course_id=?"
	        );
	        ps.setInt(1, courseId);
	        ResultSet rs = ps.executeQuery();

	        while (rs.next()) {
	            Semester s = new Semester();
	            s.setSem_id(rs.getInt("sem_id"));
	            s.setSem_number(rs.getInt("sem_number"));   // <-- THIS MUST MATCH DB
	            s.setCourse_id(rs.getInt("course_id"));

	            System.out.println("Loaded Semester: " + s.getSem_number());
	            list.add(s);
	        }
	    } catch (Exception e) {
	        e.printStackTrace();
	    }
	    return list;
	}
	public static List<Semester> getAllSemesters() {
	    List<Semester> list = new ArrayList<>();
	    try {
	        Connection con = DB.getConnection();
	        PreparedStatement ps = con.prepareStatement("SELECT * FROM semester");
	        ResultSet rs = ps.executeQuery();

	        while(rs.next()){
	            Semester s = new Semester();
	            s.setSem_id(rs.getInt("sem_id"));
	            s.setSem_number(rs.getInt("sem_no"));
	            list.add(s);
	        }
	    } catch(Exception e){
	        e.printStackTrace();
	    }
	    return list;
	}


}