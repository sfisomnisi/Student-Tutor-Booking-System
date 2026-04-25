package za.ac.tut.servlet;

import za.ac.tut.dao.BookingDAO;
import za.ac.tut.dao.StudentDAO;
import za.ac.tut.model.Booking;
import za.ac.tut.model.Student;
import za.ac.tut.model.User;
import java.io.IOException;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

public class StudentDashboardServlet extends HttpServlet {
    
    private BookingDAO bookingDAO = new BookingDAO();
    private StudentDAO studentDAO = new StudentDAO();
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");
        
        if (user == null) {
            response.sendRedirect("login.jsp?error=loginRequired");
            return;
        }
        
        Student student = studentDAO.getStudentByUserId(user.getId());
        if (student != null) {
            session.setAttribute("student", student);
            
            List<Booking> upcomingBookings = bookingDAO.getUpcomingBookingsForStudent(student.getId());
            List<Booking> allBookings = bookingDAO.getBookingsByStudent(student.getId());
            
            int totalBookings = allBookings.size();
            int completedSessions = 0;
            for (Booking b : allBookings) {
                if (b.getStatus().equals("COMPLETED")) {
                    completedSessions++;
                }
            }
            
            request.setAttribute("upcomingBookings", upcomingBookings);
            request.setAttribute("totalBookings", totalBookings);
            request.setAttribute("completedSessions", completedSessions);
        }
        
        request.getRequestDispatcher("student_dashboard.jsp").forward(request, response);
    }
}