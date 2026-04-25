package za.ac.tut.servlet;

import za.ac.tut.dao.BookingDAO;
import za.ac.tut.dao.StudentDAO;
import za.ac.tut.dao.TutorDAO;
import za.ac.tut.dao.CourseDAO;
import za.ac.tut.model.Booking;
import za.ac.tut.model.Student;
import za.ac.tut.model.Tutor;
import za.ac.tut.model.Course;
import za.ac.tut.model.User;
import java.io.IOException;
import java.math.BigDecimal;
import java.text.SimpleDateFormat;
import java.util.Date;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

public class BookSessionServlet extends HttpServlet {
    
    private BookingDAO bookingDAO = new BookingDAO();
    private StudentDAO studentDAO = new StudentDAO();
    private TutorDAO tutorDAO = new TutorDAO();
    private CourseDAO courseDAO = new CourseDAO();
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");
        
        if (user == null) {
            response.sendRedirect("login.jsp?error=loginRequired");
            return;
        }
        
        try {
            int courseId = Integer.parseInt(request.getParameter("courseId"));
            int tutorId = Integer.parseInt(request.getParameter("tutorId"));
            String sessionDateStr = request.getParameter("sessionDate");
            int durationHours = Integer.parseInt(request.getParameter("durationHours"));
            String topic = request.getParameter("topic");
            String notes = request.getParameter("notes");
            BigDecimal totalPrice = new BigDecimal(request.getParameter("totalPrice"));
            
            SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd'T'HH:mm");
            Date sessionDate = sdf.parse(sessionDateStr);
            
            Student student = studentDAO.getStudentByUserId(user.getId());
            Tutor tutor = tutorDAO.getTutorById(tutorId);
            Course course = courseDAO.getCourseById(courseId);
            
            Booking booking = new Booking(sessionDate, durationHours, totalPrice, "PENDING", topic, notes);
            booking.setStudentId(student.getId());
            booking.setTutorId(tutorId);
            booking.setCourseId(courseId);
            booking.setCourseName(course.getCourseName());
            booking.setCourseCode(course.getCourseCode());
            booking.setTutorName(tutor.getUserFullName());
            
            bookingDAO.createBooking(booking);
            
            request.setAttribute("booking", booking);
            request.getRequestDispatcher("book_session_outcome.jsp").forward(request, response);
            
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("book_session.jsp?error=failed");
        }
    }
}