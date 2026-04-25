package za.ac.tut.model;

import java.math.BigDecimal;
import java.util.Date;

public class Booking {
    private int id;
    private Date sessionDate;
    private int durationHours;
    private BigDecimal totalPrice;
    private String status;
    private String topic;
    private String notes;
    private int studentId;
    private int tutorId;
    private int courseId;
    private String studentName;
    private String tutorName;
    private String courseName;
    private String courseCode;
    
    public Booking() {}
    
    public Booking(Date sessionDate, int durationHours, BigDecimal totalPrice, String status, String topic, String notes) {
        this.sessionDate = sessionDate;
        this.durationHours = durationHours;
        this.totalPrice = totalPrice;
        this.status = status;
        this.topic = topic;
        this.notes = notes;
    }
    
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }
    public Date getSessionDate() { return sessionDate; }
    public void setSessionDate(Date sessionDate) { this.sessionDate = sessionDate; }
    public int getDurationHours() { return durationHours; }
    public void setDurationHours(int durationHours) { this.durationHours = durationHours; }
    public BigDecimal getTotalPrice() { return totalPrice; }
    public void setTotalPrice(BigDecimal totalPrice) { this.totalPrice = totalPrice; }
    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }
    public String getTopic() { return topic; }
    public void setTopic(String topic) { this.topic = topic; }
    public String getNotes() { return notes; }
    public void setNotes(String notes) { this.notes = notes; }
    public int getStudentId() { return studentId; }
    public void setStudentId(int studentId) { this.studentId = studentId; }
    public int getTutorId() { return tutorId; }
    public void setTutorId(int tutorId) { this.tutorId = tutorId; }
    public int getCourseId() { return courseId; }
    public void setCourseId(int courseId) { this.courseId = courseId; }
    public String getStudentName() { return studentName; }
    public void setStudentName(String studentName) { this.studentName = studentName; }
    public String getTutorName() { return tutorName; }
    public void setTutorName(String tutorName) { this.tutorName = tutorName; }
    public String getCourseName() { return courseName; }
    public void setCourseName(String courseName) { this.courseName = courseName; }
    public String getCourseCode() { return courseCode; }
    public void setCourseCode(String courseCode) { this.courseCode = courseCode; }
}