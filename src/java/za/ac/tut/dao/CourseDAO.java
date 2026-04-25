package za.ac.tut.dao;

import za.ac.tut.model.Course;
import za.ac.tut.model.Tutor;
import za.ac.tut.database.DatabaseConnection;
import java.sql.*;
import java.math.BigDecimal;
import java.util.ArrayList;
import java.util.List;

public class CourseDAO {
    
    public List<Course> getAllCourses() {
        List<Course> courses = new ArrayList<>();
        String sql = "SELECT * FROM COURSES ORDER BY COURSECODE";
        
        try (Connection conn = DatabaseConnection.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {
            
            while (rs.next()) {
                Course course = new Course();
                course.setId(rs.getInt("ID"));
                course.setCourseCode(rs.getString("COURSECODE"));
                course.setCourseName(rs.getString("COURSENAME"));
                course.setDepartment(rs.getString("DEPARTMENT"));
                course.setCredits(rs.getInt("CREDITS"));
                course.setDefaultPrice(rs.getBigDecimal("DEFAULTPRICE"));
                courses.add(course);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return courses;
    }
    
    public Course getCourseById(int id) {
        String sql = "SELECT * FROM COURSES WHERE ID = ?";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                Course course = new Course();
                course.setId(rs.getInt("ID"));
                course.setCourseCode(rs.getString("COURSECODE"));
                course.setCourseName(rs.getString("COURSENAME"));
                course.setDepartment(rs.getString("DEPARTMENT"));
                course.setCredits(rs.getInt("CREDITS"));
                course.setDefaultPrice(rs.getBigDecimal("DEFAULTPRICE"));
                return course;
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }
    
    public List<Tutor> getTutorsForCourse(int courseId) {
        List<Tutor> tutors = new ArrayList<>();
        String sql = "SELECT T.*, U.FULLNAME FROM TUTORS T " +
                     "JOIN TUTOR_COURSE TC ON T.ID = TC.TUTOR_ID " +
                     "JOIN USERS U ON T.USER_ID = U.ID " +
                     "WHERE TC.COURSE_ID = ?";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, courseId);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Tutor tutor = new Tutor();
                tutor.setId(rs.getInt("ID"));
                tutor.setQualification(rs.getString("QUALIFICATION"));
                tutor.setSpecialization(rs.getString("SPECIALIZATION"));
                tutor.setHourlyRate(rs.getBigDecimal("HOURLYRATE"));
                tutor.setRating(rs.getDouble("RATING"));
                tutor.setYearsOfExperience(rs.getInt("YEARSOFEXPERIENCE"));
                tutor.setUserId(rs.getInt("USER_ID"));
                tutor.setUserFullName(rs.getString("FULLNAME"));
                tutors.add(tutor);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return tutors;
    }
}