package com.complaint.model;

public class Semester {

	private int sem_id;
	private int sem_number;
	private int course_id;
	public Semester() {}

    public Semester(int sem_id, int sem_number) {
        this.sem_id = sem_id;
        this.sem_number = sem_number;
    }

	public int getSem_id() {
		return sem_id;
	}

	public void setSem_id(int sem_id) {
		this.sem_id = sem_id;
	}

	public int getSem_number() {
		return sem_number;
	}

	public void setSem_number(int sem_number) {
		this.sem_number = sem_number;
	}

	public int getCourse_id() {
		return course_id;
	}

	public void setCourse_id(int course_id) {
		this.course_id = course_id;
	}
}
