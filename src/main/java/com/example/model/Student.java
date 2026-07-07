package com.example.model;

public class Student {
    private int id;
    private String stname;
    private String course;
    private double fee;

    public Student() {}

    public Student(int id, String stname, String course, double fee) {
        this.id = id;
        this.stname = stname;
        this.course = course;
        this.fee = fee;
    }

    public Student(String stname, String course, double fee) {
        this.stname = stname;
        this.course = course;
        this.fee = fee;
    }

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public String getStname() {
        return stname;
    }

    public void setStname(String stname) {
        this.stname = stname;
    }

    public String getCourse() {
        return course;
    }

    public void setCourse(String course) {
        this.course = course;
    }

    public double getFee() {
        return fee;
    }

    public void setFee(double fee) {
        this.fee = fee;
    }
}
