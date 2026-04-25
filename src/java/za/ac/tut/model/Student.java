package za.ac.tut.model;

public class Student {
    private int id;
    private String studentNumber;
    private String department;
    private int yearOfStudy;
    private int userId;
    
    public Student() {}
    
    public Student(String studentNumber, String department, int yearOfStudy, int userId) {
        this.studentNumber = studentNumber;
        this.department = department;
        this.yearOfStudy = yearOfStudy;
        this.userId = userId;
    }
    
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }
    public String getStudentNumber() { return studentNumber; }
    public void setStudentNumber(String studentNumber) { this.studentNumber = studentNumber; }
    public String getDepartment() { return department; }
    public void setDepartment(String department) { this.department = department; }
    public int getYearOfStudy() { return yearOfStudy; }
    public void setYearOfStudy(int yearOfStudy) { this.yearOfStudy = yearOfStudy; }
    public int getUserId() { return userId; }
    public void setUserId(int userId) { this.userId = userId; }
}