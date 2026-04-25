package za.ac.tut.dao;

import za.ac.tut.model.Booking;
import za.ac.tut.database.DatabaseConnection;
import java.sql.*;
import java.math.BigDecimal;
import java.util.ArrayList;
import java.util.List;

public class BookingDAO {
    
    public void createBooking(Booking booking) {
        String sql = "INSERT INTO BOOKINGS (SESSIONDATE, DURATIONHOURS, TOTALPRICE, STATUS, TOPIC, NOTES, STUDENT_ID, TUTOR_ID, COURSE_ID) " +
                     "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            
            ps.setTimestamp(1, new Timestamp(booking.getSessionDate().getTime()));
            ps.setInt(2, booking.getDurationHours());
            ps.setBigDecimal(3, booking.getTotalPrice());
            ps.setString(4, booking.getStatus());
            ps.setString(5, booking.getTopic());
            ps.setString(6, booking.getNotes());
            ps.setInt(7, booking.getStudentId());
            ps.setInt(8, booking.getTutorId());
            ps.setInt(9, booking.getCourseId());
            ps.executeUpdate();
            
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }
    
    public List<Booking> getBookingsByStudent(int studentId) {
        List<Booking> bookings = new ArrayList<>();
        String sql = "SELECT B.*, C.COURSECODE, C.COURSENAME, U.FULLNAME AS TUTOR_NAME " +
                     "FROM BOOKINGS B " +
                     "JOIN COURSES C ON B.COURSE_ID = C.ID " +
                     "JOIN TUTORS T ON B.TUTOR_ID = T.ID " +
                     "JOIN USERS U ON T.USER_ID = U.ID " +
                     "WHERE B.STUDENT_ID = ? " +
                     "ORDER BY B.SESSIONDATE DESC";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, studentId);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Booking booking = new Booking();
                booking.setId(rs.getInt("ID"));
                booking.setSessionDate(rs.getTimestamp("SESSIONDATE"));
                booking.setDurationHours(rs.getInt("DURATIONHOURS"));
                booking.setTotalPrice(rs.getBigDecimal("TOTALPRICE"));
                booking.setStatus(rs.getString("STATUS"));
                booking.setTopic(rs.getString("TOPIC"));
                booking.setNotes(rs.getString("NOTES"));
                booking.setStudentId(rs.getInt("STUDENT_ID"));
                booking.setTutorId(rs.getInt("TUTOR_ID"));
                booking.setCourseId(rs.getInt("COURSE_ID"));
                booking.setCourseCode(rs.getString("COURSECODE"));
                booking.setCourseName(rs.getString("COURSENAME"));
                booking.setTutorName(rs.getString("TUTOR_NAME"));
                bookings.add(booking);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return bookings;
    }
    
    public List<Booking> getPendingBookingsForTutor(int tutorId) {
        List<Booking> bookings = new ArrayList<>();
        String sql = "SELECT B.*, C.COURSECODE, C.COURSENAME, U.FULLNAME AS STUDENT_NAME " +
                     "FROM BOOKINGS B " +
                     "JOIN COURSES C ON B.COURSE_ID = C.ID " +
                     "JOIN STUDENTS S ON B.STUDENT_ID = S.ID " +
                     "JOIN USERS U ON S.USER_ID = U.ID " +
                     "WHERE B.TUTOR_ID = ? AND B.STATUS = 'PENDING' " +
                     "ORDER BY B.SESSIONDATE ASC";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, tutorId);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Booking booking = new Booking();
                booking.setId(rs.getInt("ID"));
                booking.setSessionDate(rs.getTimestamp("SESSIONDATE"));
                booking.setDurationHours(rs.getInt("DURATIONHOURS"));
                booking.setTotalPrice(rs.getBigDecimal("TOTALPRICE"));
                booking.setStatus(rs.getString("STATUS"));
                booking.setTopic(rs.getString("TOPIC"));
                booking.setNotes(rs.getString("NOTES"));
                booking.setStudentId(rs.getInt("STUDENT_ID"));
                booking.setTutorId(rs.getInt("TUTOR_ID"));
                booking.setCourseId(rs.getInt("COURSE_ID"));
                booking.setCourseCode(rs.getString("COURSECODE"));
                booking.setCourseName(rs.getString("COURSENAME"));
                booking.setStudentName(rs.getString("STUDENT_NAME"));
                bookings.add(booking);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return bookings;
    }
    
    public List<Booking> getUpcomingBookingsForStudent(int studentId) {
        List<Booking> bookings = new ArrayList<>();
        String sql = "SELECT B.*, C.COURSECODE, C.COURSENAME, U.FULLNAME AS TUTOR_NAME " +
                     "FROM BOOKINGS B " +
                     "JOIN COURSES C ON B.COURSE_ID = C.ID " +
                     "JOIN TUTORS T ON B.TUTOR_ID = T.ID " +
                     "JOIN USERS U ON T.USER_ID = U.ID " +
                     "WHERE B.STUDENT_ID = ? AND B.SESSIONDATE > CURRENT_TIMESTAMP AND B.STATUS != 'CANCELLED' " +
                     "ORDER BY B.SESSIONDATE ASC";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, studentId);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Booking booking = new Booking();
                booking.setId(rs.getInt("ID"));
                booking.setSessionDate(rs.getTimestamp("SESSIONDATE"));
                booking.setDurationHours(rs.getInt("DURATIONHOURS"));
                booking.setTotalPrice(rs.getBigDecimal("TOTALPRICE"));
                booking.setStatus(rs.getString("STATUS"));
                booking.setTopic(rs.getString("TOPIC"));
                booking.setNotes(rs.getString("NOTES"));
                booking.setStudentId(rs.getInt("STUDENT_ID"));
                booking.setTutorId(rs.getInt("TUTOR_ID"));
                booking.setCourseId(rs.getInt("COURSE_ID"));
                booking.setCourseCode(rs.getString("COURSECODE"));
                booking.setCourseName(rs.getString("COURSENAME"));
                booking.setTutorName(rs.getString("TUTOR_NAME"));
                bookings.add(booking);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return bookings;
    }
    
    public void updateBookingStatus(int bookingId, String status) {
        String sql = "UPDATE BOOKINGS SET STATUS = ? WHERE ID = ?";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, status);
            ps.setInt(2, bookingId);
            ps.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }
    
    public long countBookingsByTutor(int tutorId) {
        String sql = "SELECT COUNT(*) FROM BOOKINGS WHERE TUTOR_ID = ?";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, tutorId);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                return rs.getLong(1);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0;
    }
    
    public BigDecimal calculateTotalEarnings(int tutorId) {
        String sql = "SELECT COALESCE(SUM(TOTALPRICE), 0) FROM BOOKINGS WHERE TUTOR_ID = ? AND STATUS = 'COMPLETED'";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, tutorId);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                return rs.getBigDecimal(1);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return BigDecimal.ZERO;
    }
}