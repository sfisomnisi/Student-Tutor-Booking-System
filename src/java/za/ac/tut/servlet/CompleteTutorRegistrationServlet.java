package za.ac.tut.servlet;

import za.ac.tut.dao.UserDAO;
import za.ac.tut.dao.TutorDAO;
import za.ac.tut.model.Tutor;
import java.io.IOException;
import java.math.BigDecimal;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

public class CompleteTutorRegistrationServlet extends HttpServlet {
    
    private TutorDAO tutorDAO = new TutorDAO();
    private UserDAO userDAO = new UserDAO();
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        int userId = Integer.parseInt(request.getParameter("userId"));
        String qualification = request.getParameter("qualification");
        String specialization = request.getParameter("specialization");
        BigDecimal hourlyRate = new BigDecimal(request.getParameter("hourlyRate"));
        int yearsOfExperience = Integer.parseInt(request.getParameter("yearsOfExperience"));
        
        Tutor tutor = new Tutor(qualification, specialization, hourlyRate, yearsOfExperience, userId);
        tutorDAO.createTutor(tutor);
        
        String fullName = userDAO.getUserById(userId).getFullName();
        
        request.setAttribute("fullName", fullName);
        request.setAttribute("userType", "TUTOR");
        request.getRequestDispatcher("register_outcome.jsp").forward(request, response);
    }
}