package com.complaint.DAO;

import java.sql.*;
import com.complaint.model.Student;

public class StudentDAO {

    public static Student getStudentByRoll(String roll){
        Student s = null;

        try {
            Connection con = DB.getConnection();
            PreparedStatement ps = con.prepareStatement(
                "SELECT * FROM student WHERE roll_no=?"
            );
            ps.setString(1, roll);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                s = new Student();
                s.setStudent_id(rs.getInt("student_id"));
                s.setRoll_no(rs.getString("roll_no"));
                s.setName(rs.getString("name"));
                s.setPhone(rs.getString("phone"));
                s.setEmail(rs.getString("email"));
                s.setCourse_id(rs.getInt("course_id"));
                s.setBranch_id(rs.getInt("branch_id"));
                s.setSem_id(rs.getInt("semester_id"));
            }

        } catch (Exception e) { e.printStackTrace(); }

        return s;
    }

    public static int getStudentIdByRoll(String roll){
        int id = 0;

        try {
            Connection con = DB.getConnection();
            PreparedStatement ps = con.prepareStatement(
                "SELECT student_id FROM student WHERE roll_no=?"
            );
            ps.setString(1, roll);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                id = rs.getInt(1);
            }

        } catch (Exception e) { e.printStackTrace(); }

        return id;
    }
}