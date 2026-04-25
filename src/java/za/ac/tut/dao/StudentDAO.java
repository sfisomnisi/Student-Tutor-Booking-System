package za.ac.tut.dao;

import za.ac.tut.model.Student;
import za.ac.tut.database.DatabaseConnection;
import java.sql.*;

public class StudentDAO {
    
    public void createStudent(Student student) {
        String sql = "INSERT INTO STUDENTS (STUDENTNUMBER, DEPARTMENT, YEAROFSTUDY, USER_ID) VALUES (?, ?, ?, ?)";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            
            ps.setString(1, student.getStudentNumber());
            ps.setString(2, student.getDepartment());
            ps.setInt(3, student.getYearOfStudy());
            ps.setInt(4, student.getUserId());
            ps.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }
    
    public Student getStudentByUserId(int userId) {
        String sql = "SELECT * FROM STUDENTS WHERE USER_ID = ?";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            
            ps.setInt(1, userId);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                Student student = new Student();
                student.setId(rs.getInt("ID"));
                student.setStudentNumber(rs.getString("STUDENTNUMBER"));
                student.setDepartment(rs.getString("DEPARTMENT"));
                student.setYearOfStudy(rs.getInt("YEAROFSTUDY"));
                student.setUserId(rs.getInt("USER_ID"));
                return student;
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }
}