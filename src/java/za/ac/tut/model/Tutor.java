package za.ac.tut.model;

import java.math.BigDecimal;

public class Tutor {
    private int id;
    private String qualification;
    private String specialization;
    private BigDecimal hourlyRate;
    private double rating;
    private int yearsOfExperience;
    private int userId;
    private String userFullName;
    
    public Tutor() {}
    
    public Tutor(String qualification, String specialization, BigDecimal hourlyRate, int yearsOfExperience, int userId) {
        this.qualification = qualification;
        this.specialization = specialization;
        this.hourlyRate = hourlyRate;
        this.yearsOfExperience = yearsOfExperience;
        this.userId = userId;
        this.rating = 0.0;
    }
    
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }
    public String getQualification() { return qualification; }
    public void setQualification(String qualification) { this.qualification = qualification; }
    public String getSpecialization() { return specialization; }
    public void setSpecialization(String specialization) { this.specialization = specialization; }
    public BigDecimal getHourlyRate() { return hourlyRate; }
    public void setHourlyRate(BigDecimal hourlyRate) { this.hourlyRate = hourlyRate; }
    public double getRating() { return rating; }
    public void setRating(double rating) { this.rating = rating; }
    public int getYearsOfExperience() { return yearsOfExperience; }
    public void setYearsOfExperience(int yearsOfExperience) { this.yearsOfExperience = yearsOfExperience; }
    public int getUserId() { return userId; }
    public void setUserId(int userId) { this.userId = userId; }
    public String getUserFullName() { return userFullName; }
    public void setUserFullName(String userFullName) { this.userFullName = userFullName; }
}