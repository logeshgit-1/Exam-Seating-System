package com.exam.model;

public class Student {
    private int id;
    private String regNo;
    private String name;
    private String department;
    private int semester;

    public Student() {}

    public Student(int id, String regNo, String name, String department, int semester) {
        this.id = id;
        this.regNo = regNo;
        this.name = name;
        this.department = department;
        this.semester = semester;
    }

    public int getId() { return id; }
    public void setId(int id) { this.id = id; }
    public String getRegNo() { return regNo; }
    public void setRegNo(String regNo) { this.regNo = regNo; }
    public String getName() { return name; }
    public void setName(String name) { this.name = name; }
    public String getDepartment() { return department; }
    public void setDepartment(String department) { this.department = department; }
    public int getSemester() { return semester; }
    public void setSemester(int semester) { this.semester = semester; }
}
