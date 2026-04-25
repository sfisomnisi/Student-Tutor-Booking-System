package za.ac.tut.dao;

import za.ac.tut.model.Tutor;
import za.ac.tut.database.DatabaseConnection;
import java.math.BigDecimal;
import java.sql.*;

public class TutorDAO {
    
    public void createTutor(Tutor tutor) {
        String sql = "INSERT INTO TUTORS (QUALIFICATION, SPECIALIZATION, HOURLYRATE, RATING, YEARSOFEXPERIENCE, USER_ID) VALUES (?, ?, ?, ?, ?, ?)";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            
            ps.setString(1, tutor.getQualification());
            ps.setString(2, tutor.getSpecialization());
            ps.setBigDecimal(3, tutor.getHourlyRate());
            ps.setDouble(4, tutor.getRating());
            ps.setInt(5, tutor.getYearsOfExperience());
            ps.setInt(6, tutor.getUserId());
            ps.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }
    
    public Tutor getTutorByUserId(int userId) {
        String sql = "SELECT T.*, U.FULLNAME FROM TUTORS T JOIN USERS U ON T.USER_ID = U.ID WHERE T.USER_ID = ?";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            
            ps.setInt(1, userId);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                Tutor tutor = new Tutor();
                tutor.setId(rs.getInt("ID"));
                tutor.setQualification(rs.getString("QUALIFICATION"));
                tutor.setSpecialization(rs.getString("SPECIALIZATION"));
                tutor.setHourlyRate(rs.getBigDecimal("HOURLYRATE"));
                tutor.setRating(rs.getDouble("RATING"));
                tutor.setYearsOfExperience(rs.getInt("YEARSOFEXPERIENCE"));
                tutor.setUserId(rs.getInt("USER_ID"));
                tutor.setUserFullName(rs.getString("FULLNAME"));
                return tutor;
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }
    
    public Tutor getTutorById(int tutorId) {
        String sql = "SELECT T.*, U.FULLNAME FROM TUTORS T JOIN USERS U ON T.USER_ID = U.ID WHERE T.ID = ?";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            
            ps.setInt(1, tutorId);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                Tutor tutor = new Tutor();
                tutor.setId(rs.getInt("ID"));
                tutor.setQualification(rs.getString("QUALIFICATION"));
                tutor.setSpecialization(rs.getString("SPECIALIZATION"));
                tutor.setHourlyRate(rs.getBigDecimal("HOURLYRATE"));
                tutor.setRating(rs.getDouble("RATING"));
                tutor.setYearsOfExperience(rs.getInt("YEARSOFEXPERIENCE"));
                tutor.setUserId(rs.getInt("USER_ID"));
                tutor.setUserFullName(rs.getString("FULLNAME"));
                return tutor;
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }
    
    public BigDecimal getTutorHourlyRate(int tutorId) {
        String sql = "SELECT HOURLYRATE FROM TUTORS WHERE ID = ?";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, tutorId);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                return rs.getBigDecimal("HOURLYRATE");
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return BigDecimal.ZERO;
    }
}