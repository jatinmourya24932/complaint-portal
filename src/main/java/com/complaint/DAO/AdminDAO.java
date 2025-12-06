package com.complaint.DAO;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class AdminDAO {

    // Lightweight DTO for view-layer
    public static class ComplaintView {
        private int complaint_id;
        private String roll_no;
        private String faculty_name;
        private int branch_id;
        private int sem_id;
        private String category;
        private String complaint_text;
        private int status_id;
        private Timestamp created_at;

        // getters & setters
        public int getComplaint_id() { return complaint_id; }
        public void setComplaint_id(int complaint_id) { this.complaint_id = complaint_id; }

        public String getRoll_no() { return roll_no; }
        public void setRoll_no(String roll_no) { this.roll_no = roll_no; }

        public String getFaculty_name() { return faculty_name; }
        public void setFaculty_name(String faculty_name) { this.faculty_name = faculty_name; }

        public int getBranch_id() { return branch_id; }
        public void setBranch_id(int branch_id) { this.branch_id = branch_id; }

        public int getSem_id() { return sem_id; }
        public void setSem_id(int sem_id) { this.sem_id = sem_id; }

        public String getCategory() { return category; }
        public void setCategory(String category) { this.category = category; }

        public String getComplaint_text() { return complaint_text; }
        public void setComplaint_text(String complaint_text) { this.complaint_text = complaint_text; }

        public int getStatus_id() { return status_id; }
        public void setStatus_id(int status_id) { this.status_id = status_id; }

        public Timestamp getCreated_at() { return created_at; }
        public void setCreated_at(Timestamp created_at) { this.created_at = created_at; }
    }

    // COUNT helpers
    public static int countTotalStudents() {
        int total = 0;
        try (Connection con = DB.getConnection();
             PreparedStatement ps = con.prepareStatement("SELECT COUNT(*) FROM student");
             ResultSet rs = ps.executeQuery()) {
            if (rs.next()) total = rs.getInt(1);
        } catch (Exception e) { e.printStackTrace(); }
        return total;
    }

    public static int countTotalFaculty() {
        int total = 0;
        try (Connection con = DB.getConnection();
             PreparedStatement ps = con.prepareStatement("SELECT COUNT(*) FROM faculty");
             ResultSet rs = ps.executeQuery()) {
            if (rs.next()) total = rs.getInt(1);
        } catch (Exception e) { e.printStackTrace(); }
        return total;
    }

    public static int countTotalComplaints() {
        int total = 0;
        try (Connection con = DB.getConnection();
             PreparedStatement ps = con.prepareStatement("SELECT COUNT(*) FROM complaint");
             ResultSet rs = ps.executeQuery()) {
            if (rs.next()) total = rs.getInt(1);
        } catch (Exception e) { e.printStackTrace(); }
        return total;
    }

    public static int countByStatus(int statusId) {
        int total = 0;
        try (Connection con = DB.getConnection();
             PreparedStatement ps = con.prepareStatement("SELECT COUNT(*) FROM complaint WHERE status_id = ?")) {
            ps.setInt(1, statusId);
            try (ResultSet rs = ps.executeQuery()) { if (rs.next()) total = rs.getInt(1); }
        } catch (Exception e) { e.printStackTrace(); }
        return total;
    }

    // Get complaint list with optional filters (status, branch, sem, searchText). Limit + offset for pagination.
    public static List<ComplaintView> getComplaints(Integer statusId, Integer branchId, Integer semId, String search, int limit, int offset) {
        List<ComplaintView> list = new ArrayList<>();
        StringBuilder sql = new StringBuilder(
            "SELECT c.complaint_id, c.branch_id, c.sem_id, c.category, c.complaint_text, c.status_id, c.created_at, " +
            "s.roll_no AS roll_no, f.name AS faculty_name " +
            "FROM complaint c " +
            "LEFT JOIN student s ON c.student_id = s.student_id " +
            "LEFT JOIN faculty f ON c.faculty_id = f.faculty_id " +
            "WHERE 1=1 "
        );

        List<Object> params = new ArrayList<>();

        if (statusId != null) { sql.append(" AND c.status_id = ?"); params.add(statusId); }
        if (branchId != null) { sql.append(" AND c.branch_id = ?"); params.add(branchId); }
        if (semId != null) { sql.append(" AND c.sem_id = ?"); params.add(semId); }
        if (search != null && !search.trim().isEmpty()) {
            sql.append(" AND (s.roll_no LIKE ? OR f.name LIKE ? OR c.category LIKE ? OR c.complaint_text LIKE ?)");
            String like = "%" + search.trim() + "%";
            params.add(like); params.add(like); params.add(like); params.add(like);
        }

        sql.append(" ORDER BY c.created_at DESC LIMIT ? OFFSET ?");
        params.add(limit);
        params.add(offset);

        try (Connection con = DB.getConnection();
             PreparedStatement ps = con.prepareStatement(sql.toString())) {

            for (int i = 0; i < params.size(); i++) {
                ps.setObject(i + 1, params.get(i));
            }

            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    ComplaintView v = new ComplaintView();
                    v.setComplaint_id(rs.getInt("complaint_id"));
                    v.setBranch_id(rs.getInt("branch_id"));
                    v.setSem_id(rs.getInt("sem_id"));
                    v.setCategory(rs.getString("category"));
                    v.setComplaint_text(rs.getString("complaint_text"));
                    v.setStatus_id(rs.getInt("status_id"));
                    v.setCreated_at(rs.getTimestamp("created_at"));
                    v.setRoll_no(rs.getString("roll_no"));
                    v.setFaculty_name(rs.getString("faculty_name"));
                    list.add(v);
                }
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }

}

/*
 * package com.complaint.DAO;
 * 
 * import java.sql.*; import java.util.*;
 * 
 * public class AdminDAO {
 * 
 * -------------------------- BASIC COUNT QUERIES ---------------------------
 * 
 * public static int countTotalStudents() { String sql =
 * "SELECT COUNT(*) FROM student"; try (Connection con = DB.getConnection();
 * PreparedStatement ps = con.prepareStatement(sql); ResultSet rs =
 * ps.executeQuery()) { if (rs.next()) return rs.getInt(1); } catch (Exception
 * e) { e.printStackTrace(); } return 0; }
 * 
 * public static int countTotalFaculty() { String sql =
 * "SELECT COUNT(*) FROM faculty"; try (Connection con = DB.getConnection();
 * PreparedStatement ps = con.prepareStatement(sql); ResultSet rs =
 * ps.executeQuery()) { if (rs.next()) return rs.getInt(1); } catch (Exception
 * e) { e.printStackTrace(); } return 0; }
 * 
 * public static int countTotalComplaints() { String sql =
 * "SELECT COUNT(*) FROM complaint"; try (Connection con = DB.getConnection();
 * PreparedStatement ps = con.prepareStatement(sql); ResultSet rs =
 * ps.executeQuery()) { if (rs.next()) return rs.getInt(1); } catch (Exception
 * e) { e.printStackTrace(); } return 0; }
 * 
 * public static int countByStatus(int statusId) { String sql =
 * "SELECT COUNT(*) FROM complaint WHERE status_id=?"; try (Connection con =
 * DB.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {
 * ps.setInt(1, statusId); ResultSet rs = ps.executeQuery(); if (rs.next())
 * return rs.getInt(1); } catch (Exception e) { e.printStackTrace(); } return 0;
 * }
 * 
 * 
 * -------------------------- COMPLAINT VIEW MODEL ---------------------------
 * public static class ComplaintView { public int complaintId; public String
 * studentName; public String rollNo; public String facultyName; public String
 * courseName; public String branchName; public String semesterName; public
 * String category; public String text; public String createdAt; public String
 * status;
 * 
 * public ComplaintView(int complaintId, String studentName, String rollNo,
 * String facultyName, String courseName, String branchName, String
 * semesterName, String category, String text, String createdAt, String status)
 * { this.complaintId = complaintId; this.studentName = studentName; this.rollNo
 * = rollNo; this.facultyName = facultyName; this.courseName = courseName;
 * this.branchName = branchName; this.semesterName = semesterName; this.category
 * = category; this.text = text; this.createdAt = createdAt; this.status =
 * status; } }
 * 
 * 
 * -------------------------- FETCH COMPLAINT LIST (FILTERS)
 * ---------------------------
 * 
 * public static List<ComplaintView> getAllComplaints( Integer statusId, Integer
 * branchId, Integer semId, String search, int limit, int offset) {
 * 
 * List<ComplaintView> list = new ArrayList<>();
 * 
 * StringBuilder sql = new StringBuilder(
 * "SELECT c.complaint_id, s.name AS student_name, s.roll_no, " +
 * "f.name AS faculty_name, cr.name AS course_name, b.name AS branch_name, " +
 * "se.sem_number AS semester_name, c.category, c.complaint_text, " +
 * "c.created_at, st.status_name " + "FROM complaint c " +
 * "LEFT JOIN student s ON c.student_id = s.student_id " +
 * "LEFT JOIN faculty f ON c.faculty_id = f.faculty_id " +
 * "LEFT JOIN courses cr ON c.course_id = cr.course_id " +
 * "LEFT JOIN branch b ON c.branch_id = b.branch_id " +
 * "LEFT JOIN semester se ON c.sem_id = se.sem_id " +
 * "LEFT JOIN status st ON c.status_id = st.status_id WHERE 1=1 " );
 * 
 * List<Object> params = new ArrayList<>();
 * 
 * // Filtering if (statusId != null && statusId > 0) {
 * sql.append(" AND c.status_id = ?"); params.add(statusId); } if (branchId !=
 * null && branchId > 0) { sql.append(" AND c.branch_id = ?");
 * params.add(branchId); } if (semId != null && semId > 0) {
 * sql.append(" AND c.sem_id = ?"); params.add(semId); } if (search != null &&
 * search.trim().length() > 0) { sql.
 * append(" AND (s.name LIKE ? OR s.roll_no LIKE ? OR c.category LIKE ? OR c.complaint_text LIKE ?)"
 * ); params.add("%" + search + "%"); params.add("%" + search + "%");
 * params.add("%" + search + "%"); params.add("%" + search + "%"); }
 * 
 * sql.append(" ORDER BY c.created_at DESC LIMIT ? OFFSET ?");
 * params.add(limit); params.add(offset);
 * 
 * try (Connection con = DB.getConnection(); PreparedStatement ps =
 * con.prepareStatement(sql.toString())) {
 * 
 * for (int i = 0; i < params.size(); i++) ps.setObject(i + 1, params.get(i));
 * 
 * ResultSet rs = ps.executeQuery();
 * 
 * while (rs.next()) { list.add(new ComplaintView( rs.getInt("complaint_id"),
 * rs.getString("student_name"), rs.getString("roll_no"),
 * rs.getString("faculty_name"), rs.getString("course_name"),
 * rs.getString("branch_name"), rs.getString("semester_name"),
 * rs.getString("category"), rs.getString("complaint_text"),
 * rs.getString("created_at"), rs.getString("status_name") )); }
 * 
 * } catch (Exception e) { e.printStackTrace(); }
 * 
 * return list; }
 * 
 * }
 * 
 */

/*
 * package com.complaint.DAO;
 * 
 * import java.sql.*; import java.util.ArrayList; import java.util.List;
 * 
 * public class AdminDAO {
 * 
 * // Lightweight DTO for view-layer public static class ComplaintView { private
 * int complaint_id; private String roll_no; private String faculty_name;
 * private int branch_id; private int sem_id; private String category; private
 * String complaint_text; private int status_id; private Timestamp created_at;
 * 
 * // getters & setters public int getComplaint_id() { return complaint_id; }
 * public void setComplaint_id(int complaint_id) { this.complaint_id =
 * complaint_id; }
 * 
 * public String getRoll_no() { return roll_no; } public void setRoll_no(String
 * roll_no) { this.roll_no = roll_no; }
 * 
 * public String getFaculty_name() { return faculty_name; } public void
 * setFaculty_name(String faculty_name) { this.faculty_name = faculty_name; }
 * 
 * public int getBranch_id() { return branch_id; } public void setBranch_id(int
 * branch_id) { this.branch_id = branch_id; }
 * 
 * public int getSem_id() { return sem_id; } public void setSem_id(int sem_id) {
 * this.sem_id = sem_id; }
 * 
 * public String getCategory() { return category; } public void
 * setCategory(String category) { this.category = category; }
 * 
 * public String getComplaint_text() { return complaint_text; } public void
 * setComplaint_text(String complaint_text) { this.complaint_text =
 * complaint_text; }
 * 
 * public int getStatus_id() { return status_id; } public void setStatus_id(int
 * status_id) { this.status_id = status_id; }
 * 
 * public Timestamp getCreated_at() { return created_at; } public void
 * setCreated_at(Timestamp created_at) { this.created_at = created_at; } }
 * 
 * // COUNT helpers public static int countTotalStudents() { int total = 0; try
 * (Connection con = DB.getConnection(); PreparedStatement ps =
 * con.prepareStatement("SELECT COUNT(*) FROM student"); ResultSet rs =
 * ps.executeQuery()) { if (rs.next()) total = rs.getInt(1); } catch (Exception
 * e) { e.printStackTrace(); } return total; }
 * 
 * public static int countTotalFaculty() { int total = 0; try (Connection con =
 * DB.getConnection(); PreparedStatement ps =
 * con.prepareStatement("SELECT COUNT(*) FROM faculty"); ResultSet rs =
 * ps.executeQuery()) { if (rs.next()) total = rs.getInt(1); } catch (Exception
 * e) { e.printStackTrace(); } return total; }
 * 
 * public static int countTotalComplaints() { int total = 0; try (Connection con
 * = DB.getConnection(); PreparedStatement ps =
 * con.prepareStatement("SELECT COUNT(*) FROM complaint"); ResultSet rs =
 * ps.executeQuery()) { if (rs.next()) total = rs.getInt(1); } catch (Exception
 * e) { e.printStackTrace(); } return total; }
 * 
 * public static int countByStatus(int statusId) { int total = 0; try
 * (Connection con = DB.getConnection(); PreparedStatement ps =
 * con.prepareStatement("SELECT COUNT(*) FROM complaint WHERE status_id = ?")) {
 * ps.setInt(1, statusId); try (ResultSet rs = ps.executeQuery()) { if
 * (rs.next()) total = rs.getInt(1); } } catch (Exception e) {
 * e.printStackTrace(); } return total; }
 * 
 * // Get complaint list with optional filters (status, branch, sem,
 * searchText). Limit + offset for pagination. public static List<ComplaintView>
 * getComplaints(Integer statusId, Integer branchId, Integer semId, String
 * search, int limit, int offset) { List<ComplaintView> list = new
 * ArrayList<>(); StringBuilder sql = new StringBuilder(
 * "SELECT c.complaint_id, c.branch_id, c.sem_id, c.category, c.complaint_text, c.status_id, c.created_at, "
 * + "s.roll_no AS roll_no, f.name AS faculty_name " + "FROM complaint c " +
 * "LEFT JOIN student s ON c.student_id = s.student_id " +
 * "LEFT JOIN faculty f ON c.faculty_id = f.faculty_id " + "WHERE 1=1 " );
 * 
 * List<Object> params = new ArrayList<>();
 * 
 * if (statusId != null) { sql.append(" AND c.status_id = ?");
 * params.add(statusId); } if (branchId != null) {
 * sql.append(" AND c.branch_id = ?"); params.add(branchId); } if (semId !=
 * null) { sql.append(" AND c.sem_id = ?"); params.add(semId); } if (search !=
 * null && !search.trim().isEmpty()) { sql.
 * append(" AND (s.roll_no LIKE ? OR f.name LIKE ? OR c.category LIKE ? OR c.complaint_text LIKE ?)"
 * ); String like = "%" + search.trim() + "%"; params.add(like);
 * params.add(like); params.add(like); params.add(like); }
 * 
 * sql.append(" ORDER BY c.created_at DESC LIMIT ? OFFSET ?");
 * params.add(limit); params.add(offset);
 * 
 * try (Connection con = DB.getConnection(); PreparedStatement ps =
 * con.prepareStatement(sql.toString())) {
 * 
 * for (int i = 0; i < params.size(); i++) { ps.setObject(i + 1, params.get(i));
 * }
 * 
 * try (ResultSet rs = ps.executeQuery()) { while (rs.next()) { ComplaintView v
 * = new ComplaintView(); v.setComplaint_id(rs.getInt("complaint_id"));
 * v.setBranch_id(rs.getInt("branch_id")); v.setSem_id(rs.getInt("sem_id"));
 * v.setCategory(rs.getString("category"));
 * v.setComplaint_text(rs.getString("complaint_text"));
 * v.setStatus_id(rs.getInt("status_id"));
 * v.setCreated_at(rs.getTimestamp("created_at"));
 * v.setRoll_no(rs.getString("roll_no"));
 * v.setFaculty_name(rs.getString("faculty_name")); list.add(v); } }
 * 
 * } catch (Exception e) { e.printStackTrace(); }
 * 
 * return list; }
 * 
 * }
 */