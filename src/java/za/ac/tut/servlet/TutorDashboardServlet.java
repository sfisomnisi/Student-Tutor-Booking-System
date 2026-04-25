package za.ac.tut.servlet;

import za.ac.tut.dao.BookingDAO;
import za.ac.tut.dao.TutorDAO;
import za.ac.tut.model.Booking;
import za.ac.tut.model.Tutor;
import za.ac.tut.model.User;
import java.io.IOException;
import java.math.BigDecimal;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

public class TutorDashboardServlet extends HttpServlet {
    
    private BookingDAO bookingDAO = new BookingDAO();
    private TutorDAO tutorDAO = new TutorDAO();
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");
        
        if (user == null) {
            response.sendRedirect("login.jsp?error=loginRequired");
            return;
        }
        
        Tutor tutor = tutorDAO.getTutorByUserId(user.getId());
        if (tutor != null) {
            session.setAttribute("tutor", tutor);
            
            List<Booking> pendingRequests = bookingDAO.getPendingBookingsForTutor(tutor.getId());
            long totalSessions = bookingDAO.countBookingsByTutor(tutor.getId());
            BigDecimal totalEarnings = bookingDAO.calculateTotalEarnings(tutor.getId());
            double averageRating = tutor.getRating();
            
            request.setAttribute("pendingRequests", pendingRequests);
            request.setAttribute("totalSessions", totalSessions);
            request.setAttribute("totalEarnings", totalEarnings);
            request.setAttribute("averageRating", averageRating);
        }
        
        request.getRequestDispatcher("tutor_dashboard.jsp").forward(request, response);
    }
}