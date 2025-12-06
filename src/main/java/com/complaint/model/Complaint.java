package com.complaint.model;

public class Complaint {

	private int complaint_id;
	private String roll_no;
	private int student_id;
	private int faculty_id;
	private int course_id;
	private int branch_id;
	private String branch_name;
	private int sem_id;
	private String Category_name;
	private String Faculty_name;
	private String Status;
	private String Created_at;
	private int category_id;
	private String complaint_text;

	private boolean anonymous;
	private String tracking_id;

	private double attendance_percent;
	private String validity_status;
	private int status_id;
	// HOD Fields
		private String hod_status;
		private String hod_remarks;

		// Student info for HOD dashboard
		private String student_name;
		private String student_roll;

		// Faculty display
		private String facultyName;

	public int getComplaint_id() {
		return complaint_id;
	}

	public void setComplaint_id(int complaint_id) {
		this.complaint_id = complaint_id;
	}

	public int getStudent_id() {
		return student_id;
	}

	public void setStudent_id(int student_id) {
		this.student_id = student_id;
	}

	public int getFaculty_id() {
		return faculty_id;
	}

	public void setFaculty_id(int faculty_id) {
		this.faculty_id = faculty_id;
	}

	public int getCourse_id() {
		return course_id;
	}

	public void setCourse_id(int course_id) {
		this.course_id = course_id;
	}

	public int getBranch_id() {
		return branch_id;
	}

	public void setBranch_id(int branch_id) {
		this.branch_id = branch_id;
	}

	public int getSem_id() {
		return sem_id;
	}

	public void setSem_id(int sem_id) {
		this.sem_id = sem_id;
	}

	public int getCategory_id() {
		return category_id;
	}

	public void setCategory_id(int category_id) {
		this.category_id = category_id;
	}

	public String getComplaint_text() {
		return complaint_text;
	}

	public void setComplaint_text(String complaint_text) {
		this.complaint_text = complaint_text;
	}

	public boolean isAnonymous() {
		return anonymous;
	}

	public void setAnonymous(boolean anonymous) {
		this.anonymous = anonymous;
	}

	public String getTracking_id() {
		return tracking_id;
	}

	public void setTracking_id(String tracking_id) {
		this.tracking_id = tracking_id;
	}

	public double getAttendance_percent() {
		return attendance_percent;
	}

	public void setAttendance_percent(double attendance_percent) {
		this.attendance_percent = attendance_percent;
	}

	public String getValidity_status() {
		return validity_status;
	}

	public void setValidity_status(String validity_status) {
		this.validity_status = validity_status;
	}

	public String getCategory_name() {
		return Category_name;
	}

	public void setCategory_name(String category_name) {
		Category_name = category_name;
	}

	public String getFaculty_name() {
		return Faculty_name;
	}

	public void setFaculty_name(String faculty_name) {
		Faculty_name = faculty_name;
	}

	public String getCreated_at() {
		return Created_at;
	}

	public void setCreated_at(String created_at) {
		Created_at = created_at;
	}

	public String getStatus() {
		return Status;
	}

	public void setStatus(String Status) {
		this.Status = Status;
	}

	public int getStatus_id() {
		return status_id;
	}

	public void setStatus_id(int status_id) {
		this.status_id = status_id;
	}
	public String getRoll_no() {
		return roll_no; 
		}
	public void setRoll_no(String roll_no) { 
		this.roll_no = roll_no;
		}
	public String getHod_status() {
		return hod_status;
	}

	public void setHod_status(String hod_status) {
		this.hod_status = hod_status;
	}

	public String getHod_remarks() {
		return hod_remarks;
	}

	public void setHod_remarks(String hod_remarks) {
		this.hod_remarks = hod_remarks;
	}

	public String getStudent_name() {
		return student_name;
	}

	public void setStudent_name(String student_name) {
		this.student_name = student_name;
	}

	public String getStudent_roll() {
		return student_roll;
	}

	public void setStudent_roll(String student_roll) {
		this.student_roll = student_roll;
	}

	public String getFacultyName() {
		return facultyName;
	}

	public void setFacultyName(String facultyName) {
		this.facultyName = facultyName;
	}

	public String getBranch_name() {
		return branch_name;
	}

	public void setBranch_name(String branch_name) {
		this.branch_name = branch_name;
	}

}
