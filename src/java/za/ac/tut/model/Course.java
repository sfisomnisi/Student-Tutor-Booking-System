package za.ac.tut.model;

import java.math.BigDecimal;

public class Course {
    private int id;
    private String courseCode;
    private String courseName;
    private String department;
    private int credits;
    private BigDecimal defaultPrice;
    
    public Course() {}
    
    public Course(String courseCode, String courseName, String department, int credits, BigDecimal defaultPrice) {
        this.courseCode = courseCode;
        this.courseName = courseName;
        this.department = department;
        this.credits = credits;
        this.defaultPrice = defaultPrice;
    }
    
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }
    public String getCourseCode() { return courseCode; }
    public void setCourseCode(String courseCode) { this.courseCode = courseCode; }
    public String getCourseName() { return courseName; }
    public void setCourseName(String courseName) { this.courseName = courseName; }
    public String getDepartment() { return department; }
    public void setDepartment(String department) { this.department = department; }
    public int getCredits() { return credits; }
    public void setCredits(int credits) { this.credits = credits; }
    public BigDecimal getDefaultPrice() { return defaultPrice; }
    public void setDefaultPrice(BigDecimal defaultPrice) { this.defaultPrice = defaultPrice; }
}