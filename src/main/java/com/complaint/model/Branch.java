package com.complaint.model;

public class Branch {

	private int branch_id;
	private String branch_name;
	private int course_id;
	private String course_name; 
	
	public Branch() {}

    public Branch(int branch_id, String branch_name) {
        this.branch_id = branch_id;
        this.branch_name = branch_name;
		/*
		 * this.course_id = course_id; this.setCourse_name(course_name);
		 */
    }

	public int getBranch_id() {
		return branch_id;
	}

	public void setBranch_id(int branch_id) {
		this.branch_id = branch_id;
	}

	public String getBranch_name() {
		return branch_name;
	}

	public void setBranch_name(String branch_name) {
		this.branch_name = branch_name;
	}

	public int getCourse_id() {
		return course_id;
	}

	public void setCourse_id(int course_id) {
		this.course_id = course_id;
	}

	public String getCourse_name() {
		return course_name;
	}

	public void setCourse_name(String course_name) {
		this.course_name = course_name;
	}
}
