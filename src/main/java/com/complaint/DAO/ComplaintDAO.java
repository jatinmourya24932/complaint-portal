package com.complaint.DAO;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

import com.complaint.model.Complaint;

public class ComplaintDAO {

	// Get student ID by roll
	public static int getStudentId(String roll) {
		int id = 0;
		try {
			Connection con = DB.getConnection();
			PreparedStatement ps = con.prepareStatement("SELECT student_id FROM student WHERE roll_no=?");
			ps.setString(1, roll);
			ResultSet rs = ps.executeQuery();
			if (rs.next())
				id = rs.getInt(1);
		} catch (Exception e) {
			e.printStackTrace();
		}
		return id;
	}

	// Save Complaint
	public static int saveComplaint(Complaint c) {
		int status = 0;
		try {
			Connection con = DB.getConnection();
			PreparedStatement ps = con.prepareStatement(
					"INSERT INTO complaint(student_id, faculty_id, course_id, branch_id, sem_id,category,complaint_text, anonymous, tracking_id) VALUES (?,?,?,?,?,?,?,?,?)");

			ps.setInt(1, c.getStudent_id());
			ps.setInt(2, c.getFaculty_id());
			ps.setInt(3, c.getCourse_id());
			ps.setInt(4, c.getBranch_id());
			ps.setInt(5, c.getSem_id());
			ps.setString(6, c.getCategory_name());
			ps.setString(7, c.getComplaint_text());
			ps.setBoolean(8, c.isAnonymous());
			ps.setString(9, c.getTracking_id());

			status = ps.executeUpdate();

		} catch (Exception e) {

			e.printStackTrace();

		}
		return status;
	}


public static List<Complaint> getComplaintsByBranch(int branchId){
    List<Complaint> list = new ArrayList<>();

    try {
        Connection con = DB.getConnection();
        PreparedStatement ps = con.prepareStatement(
            "SELECT * FROM complaint WHERE branch_id=? ORDER BY created_at DESC"
        );
        ps.setInt(1, branchId);
        ResultSet rs = ps.executeQuery();

        while(rs.next()){
            Complaint c = new Complaint();
            c.setComplaint_id(rs.getInt("complaint_id"));
            c.setStudent_id(rs.getInt("student_id"));
            c.setFaculty_id(rs.getInt("faculty_id"));
            c.setCourse_id(rs.getInt("course_id"));
            c.setBranch_id(rs.getInt("branch_id"));
            c.setSem_id(rs.getInt("sem_id"));
            c.setCategory_id(rs.getInt("category_id"));
            c.setComplaint_text(rs.getString("complaint_text"));
            c.setAnonymous(rs.getBoolean("anonymous"));
            c.setTracking_id(rs.getString("tracking_id"));
            c.setValidity_status(rs.getString("validity_status"));
            c.setStatus(rs.getString("hod_status"));
            c.setAttendance_percent(rs.getDouble("attendance_percent"));

            list.add(c);
        }

    } catch(Exception e) { e.printStackTrace(); }

    return list;
}
public static Complaint getComplaintById(int id){
    Complaint c = null;

    try {
        Connection con = DB.getConnection();
        PreparedStatement ps = con.prepareStatement(
            "SELECT * FROM complaint WHERE complaint_id=?"
        );
        ps.setInt(1, id);
        ResultSet rs = ps.executeQuery();

        if(rs.next()){
            c = new Complaint();
            c.setComplaint_id(rs.getInt("complaint_id"));
            c.setStudent_id(rs.getInt("student_id"));
            c.setFaculty_id(rs.getInt("faculty_id"));
            c.setCourse_id(rs.getInt("course_id"));
            c.setBranch_id(rs.getInt("branch_id"));
            c.setSem_id(rs.getInt("sem_id"));
            c.setCategory_id(rs.getInt("category_id"));
            c.setComplaint_text(rs.getString("complaint_text"));
            c.setAnonymous(rs.getBoolean("anonymous"));
            c.setTracking_id(rs.getString("tracking_id"));
            c.setValidity_status(rs.getString("validity_status"));
            c.setStatus(rs.getString("hod_status"));
            c.setAttendance_percent(rs.getDouble("attendance_percent"));
        }

    }catch(Exception e){ e.printStackTrace(); }

    return c;
}
public static int updateStatus(int id, int statusId){
    int result = 0;
    try {
        Connection con = DB.getConnection();
        PreparedStatement ps = con.prepareStatement(
            "UPDATE complaint SET status_id=? WHERE complaint_id=?"
        );
        ps.setInt(1, statusId);
        ps.setInt(2, id);

        result = ps.executeUpdate();

    }catch(Exception e){ e.printStackTrace(); }
    return result;
}
public static Complaint getComplaintByTracking(String tracking){
    Complaint c = null;

    try{
        Connection con = DB.getConnection();
        PreparedStatement ps = con.prepareStatement("SELECT * FROM complaint WHERE tracking_id=?");
        ps.setString(1, tracking);
        ResultSet rs = ps.executeQuery();

        if(rs.next()){
            c = new Complaint();
            c.setComplaint_id(rs.getInt("complaint_id"));
            c.setTracking_id(rs.getString("tracking_id"));
            c.setComplaint_text(rs.getString("complaint_text"));
            c.setCategory_name(rs.getString("category"));
            c.setFaculty_id(rs.getInt("faculty_id"));
            c.setStatus(rs.getString("hod_status"));
        }
    } catch(Exception e){
        e.printStackTrace();
    }

    return c;
}
public static List<Complaint> getAllComplaints() {
    List<Complaint> list = new ArrayList<>();

    try {
        Connection con = DB.getConnection();

        String sql =
            "SELECT c.*, " +
            "s.roll_no AS roll_no, " +
            "f.name AS faculty_name " +
            "FROM complaint c " +
            "LEFT JOIN student s ON c.student_id = s.student_id " +
            "LEFT JOIN faculty f ON c.faculty_id = f.faculty_id " +
            "ORDER BY c.complaint_id DESC";

        PreparedStatement ps = con.prepareStatement(sql);
        ResultSet rs = ps.executeQuery();

        while (rs.next()) {
            Complaint c = new Complaint();

            c.setComplaint_id(rs.getInt("complaint_id"));
            c.setStudent_id(rs.getInt("student_id"));
            c.setBranch_id(rs.getInt("branch_id"));
            c.setSem_id(rs.getInt("sem_id"));
            
            // ❌ category_id removed
            c.setComplaint_text(rs.getString("complaint_text"));
            c.setStatus_id(rs.getInt("status_id"));

            // Joined values
            c.setRoll_no(rs.getString("roll_no"));
            c.setFaculty_name(rs.getString("faculty_name"));

            list.add(c);
        }

        System.out.println("Complaints Loaded: " + list.size());

    } catch (Exception e) {
        e.printStackTrace();
    }

    return list;
}




public static int countTotal() {
    int total = 0;

    try {
        Connection con = DB.getConnection();
        PreparedStatement ps = con.prepareStatement("SELECT COUNT(*) FROM complaint");
        ResultSet rs = ps.executeQuery();
        if (rs.next()) total = rs.getInt(1);
        con.close();
    } catch (Exception e) {
        e.printStackTrace();
    }

    return total;
}
public static int countPending() {
    int total = 0;

    try {
        Connection con = DB.getConnection();
        PreparedStatement ps = con.prepareStatement(
            "SELECT COUNT(*) FROM complaint WHERE status_id=1"
        );
        ResultSet rs = ps.executeQuery();
        if (rs.next()) total = rs.getInt(1);
        con.close();
    } catch (Exception e) {
        e.printStackTrace();
    }

    return total;
}
public static int countInProgress() {
    int total = 0;

    try {
        Connection con = DB.getConnection();
        PreparedStatement ps = con.prepareStatement(
            "SELECT COUNT(*) FROM complaint WHERE status_id=2"
        );
        ResultSet rs = ps.executeQuery();
        if (rs.next()) total = rs.getInt(1);
        con.close();
    } catch (Exception e) {
        e.printStackTrace();
    }

    return total;
}
public static int countResolved() {
    int total = 0;

    try {
        Connection con = DB.getConnection();
        PreparedStatement ps = con.prepareStatement(
            "SELECT COUNT(*) FROM complaint WHERE status_id=3"
        );
        ResultSet rs = ps.executeQuery();
        if (rs.next()) total = rs.getInt(1);
        con.close();
    } catch (Exception e) {
        e.printStackTrace();
    }

    return total;
}
//==============================
//HOD: Get Complaints with Joined Data
//==============================
public static List<Complaint> getComplaintsForHOD(int branchId) {

 List<Complaint> list = new ArrayList<>();

 try {
     Connection con = DB.getConnection();

//     String sql =
//         "SELECT c.*, " +
//         "s.name AS student_name, s.roll_no AS roll_no, " +
//         "f.name AS faculty_name " +
//         "FROM complaint c " +
//         "LEFT JOIN student s ON c.student_id = s.student_id " +
//         "LEFT JOIN faculty f ON c.faculty_id = f.faculty_id " +
//         "WHERE c.branch_id = ? " +
//         "ORDER BY c.created_at DESC";
     // main code do not remove it 
//     String sql =
//             "SELECT \r\n"
//             + "    c.*, \r\n"
//             + "    s.name AS student_name, \r\n"
//             + "    s.roll_no,\r\n"
//             + "    f.name AS faculty_name,\r\n"
//             + "    b.branch_name AS branch_name,\r\n"
//             + "    s.sem_id AS sem_id\r\n"
//             + "FROM complaint c\r\n"
//             + "JOIN student s ON c.student_id = s.student_id\r\n"
//             + "LEFT JOIN faculty f ON c.faculty_id = f.faculty_id\r\n"
//             + "LEFT JOIN branch b ON c.branch_id = b.branch_id\r\n"
//             + "LEFT JOIN semester sem ON c.sem_id = sem.sem_id\r\n"
//             + "WHERE c.branch_id = ?\r\n"
//             + "ORDER BY c.complaint_id DESC\r\n"
//             + "";
     String sql =
    		    "SELECT " +
    		    "c.*, " +
    		    "cat.category_name AS category_name, " +
    		    "s.name AS student_name, " +
    		    "s.roll_no, " +
    		    "f.name AS faculty_name, " +
    		    "b.branch_name AS branch_name, " +
    		    "c.sem_id AS sem_id " +
    		    "FROM complaint c " +
    		    "LEFT JOIN complaint_category cat ON c.category = cat.category_id " +
    		    "JOIN student s ON c.student_id = s.student_id " +
    		    "LEFT JOIN faculty f ON c.faculty_id = f.faculty_id " +
    		    "LEFT JOIN branch b ON c.branch_id = b.branch_id " +
    		    "LEFT JOIN semester sem ON c.sem_id = sem.sem_id " +
    		    "WHERE c.branch_id = ? " +
    		    "ORDER BY c.complaint_id DESC";



     PreparedStatement ps = con.prepareStatement(sql);
     ps.setInt(1, branchId);

     ResultSet rs = ps.executeQuery();

     while (rs.next()) {

         Complaint c = new Complaint();

         // Main complaint data
         c.setComplaint_id(rs.getInt("complaint_id"));
         c.setComplaint_text(rs.getString("complaint_text"));
         c.setStatus_id(rs.getInt("status_id"));
         c.setBranch_id(rs.getInt("branch_id"));
        c.setBranch_name(rs.getString("branch_name"));
     
        c.setCategory_name(rs.getString("category_name"));

        
         c.setSem_id(rs.getInt("sem_id"));
         c.setCreated_at(rs.getString("created_at"));

         // HOD fields
         c.setHod_status(rs.getString("hod_status"));
         c.setHod_remarks(rs.getString("hod_remarks"));

         // Student info
         c.setStudent_name(rs.getString("student_name"));
         c.setRoll_no(rs.getString("roll_no"));

         // Faculty info
         c.setFaculty_name(rs.getString("faculty_name"));

         list.add(c);
     }

 } catch (Exception e) {
     e.printStackTrace();
 }

 return list;
}
//==============================
//HOD: Approve / Reject Complaint
//==============================
public static int updateHODStatus(int complaintId, String status, String remarks) {
 int result = 0;
 try {
     Connection con = DB.getConnection();

     String sql = "UPDATE complaint SET hod_status=?, hod_remarks=? WHERE complaint_id=?";

     PreparedStatement ps = con.prepareStatement(sql);
     ps.setString(1, status);
     ps.setString(2, remarks);
     ps.setInt(3, complaintId);

     result = ps.executeUpdate();

 } catch (Exception e) {
     e.printStackTrace();
 }
 return result;
}
public static int countBranchTotal(int branchId) {
    int total = 0;

    try {
        Connection con = DB.getConnection();
        PreparedStatement ps = con.prepareStatement(
            "SELECT COUNT(*) FROM complaint WHERE branch_id=?"
        );
        ps.setInt(1, branchId);

        ResultSet rs = ps.executeQuery();
        if (rs.next()) total = rs.getInt(1);

    } catch (Exception e) {
        e.printStackTrace();
    }

    return total;
}

public static int countBranchPending(int branchId) {
    int total = 0;

    try {
        Connection con = DB.getConnection();
        PreparedStatement ps = con.prepareStatement(
            "SELECT COUNT(*) FROM complaint WHERE branch_id=? AND status_id=1"
        );
        ps.setInt(1, branchId);

        ResultSet rs = ps.executeQuery();
        if (rs.next()) total = rs.getInt(1);

    } catch (Exception e) {
        e.printStackTrace();
    }

    return total;
}
public static int countBranchProgress(int branchId) {
    int total = 0;

    try {
        Connection con = DB.getConnection();
        PreparedStatement ps = con.prepareStatement(
            "SELECT COUNT(*) FROM complaint WHERE branch_id=? AND status_id=2"
        );
        ps.setInt(1, branchId);

        ResultSet rs = ps.executeQuery();
        if (rs.next()) total = rs.getInt(1);

    } catch (Exception e) {
        e.printStackTrace();
    }

    return total;
}
public static int countBranchResolved(int branchId) {
    int total = 0;

    try {
        Connection con = DB.getConnection();
        PreparedStatement ps = con.prepareStatement(
            "SELECT COUNT(*) FROM complaint WHERE branch_id=? AND status_id=3"
        );
        ps.setInt(1, branchId);

        ResultSet rs = ps.executeQuery();
        if (rs.next()) total = rs.getInt(1);

    } catch (Exception e) {
        e.printStackTrace();
    }

    return total;
}
public static List<Complaint> getComplaintsByStatus(int branchId, int statusId){
    List<Complaint> list = new ArrayList<>();
  
           

    try {
        Connection con = DB.getConnection();
        PreparedStatement ps = con.prepareStatement("SELECT " +
                "c.*, " +
                "cat.category_name AS category_name, " +
                "s.name AS student_name, " +
                "s.roll_no, " +
                "f.name AS faculty_name, " +
                "b.branch_name AS branch_name, " +
                "c.sem_id AS sem_id " +
                "FROM complaint c " +
                "LEFT JOIN complaint_category cat ON c.category = cat.category_id " +
                "JOIN student s ON c.student_id = s.student_id " +
                "LEFT JOIN faculty f ON c.faculty_id = f.faculty_id " +
                "LEFT JOIN branch b ON c.branch_id = b.branch_id " +
                "LEFT JOIN semester sem ON c.sem_id = sem.sem_id " +
                "WHERE c.branch_id = ? AND c.status_id = ? " +
                "ORDER BY c.complaint_id DESC"
        );

        ps.setInt(1, branchId);
        ps.setInt(2, statusId);

        ResultSet rs = ps.executeQuery();

        while(rs.next()){
            Complaint c = new Complaint();
         // Complaint table → c.*
            c.setComplaint_id(rs.getInt("complaint_id"));
            c.setComplaint_text(rs.getString("complaint_text"));
            c.setStatus_id(rs.getInt("status_id"));
            c.setHod_status(rs.getString("hod_status"));
            c.setHod_remarks(rs.getString("hod_remarks"));
            c.setCreated_at(rs.getString("created_at"));
            c.setBranch_id(rs.getInt("branch_id"));
            c.setSem_id(rs.getInt("sem_id"));

            // Joined fields
            c.setCategory_name(rs.getString("category_name"));
            c.setStudent_name(rs.getString("student_name"));
            c.setRoll_no(rs.getString("roll_no"));
            c.setFaculty_name(rs.getString("faculty_name"));
            c.setBranch_name(rs.getString("branch_name"));
            list.add(c);
        }

    } catch(Exception e){ e.printStackTrace(); }

    return list;
}






}
