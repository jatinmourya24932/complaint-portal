package com.complaint.DAO;

import java.sql.*;

public class AttendanceDAO {

    public static double getAttendancePercent(int studentId, int facultyId) {
        double percent = -1;

        try {
            Connection con = DB.getConnection();
            PreparedStatement ps = con.prepareStatement(
                "SELECT percentage FROM attendance WHERE student_id=? AND faculty_id=?"
            );

            ps.setInt(1, studentId);
            ps.setInt(2, facultyId);
            ResultSet rs = ps.executeQuery();

            if(rs.next()){
                percent = rs.getDouble("percentage");
            }

        } catch(Exception e){ e.printStackTrace(); }

        return percent;
    }
}

