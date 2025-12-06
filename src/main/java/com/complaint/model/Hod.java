package com.complaint.model;

public class Hod {

    private int hod_id;
    private String name;
    private String email;
    private int branch_id;

    public int getHod_id() {
        return hod_id;
    }

    public void setHod_id(int hod_id) {
        this.hod_id = hod_id;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public String getEmail() {
        return email;
    }

    public void setEmail(String email) {
        this.email = email;
    }

    public int getBranch_id() {
        return branch_id;
    }

    public void setBranch_id(int branch_id) {
        this.branch_id = branch_id;
    }
}
