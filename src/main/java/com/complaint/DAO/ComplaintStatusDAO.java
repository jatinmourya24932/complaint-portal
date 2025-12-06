package com.complaint.DAO;

import java.sql.*;
import java.util.*;
import com.complaint.model.ComplaintStatus;

public class ComplaintStatusDAO {

    public static List<ComplaintStatus> getAllStatus() {
        List<ComplaintStatus> list = new ArrayList<>();

        try {
            Connection con = DB.getConnection();
            PreparedStatement ps = con.prepareStatement("SELECT * FROM complaint_status");
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                ComplaintStatus s = new ComplaintStatus();
                s.setStatus_id(rs.getInt("status_id"));
                s.setStatus_name(rs.getString("status_name"));
                list.add(s);
            }

        } catch(Exception e) {
            e.printStackTrace();
        }

        return list;
    }
}
