package za.ac.tut.servlet;

import za.ac.tut.dao.UserDAO;
import za.ac.tut.dao.StudentDAO;
import za.ac.tut.dao.TutorDAO;
import za.ac.tut.model.User;
import za.ac.tut.model.Student;
import za.ac.tut.model.Tutor;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

public class LoginServlet extends HttpServlet {
    
    private UserDAO userDAO = new UserDAO();
    private StudentDAO studentDAO = new StudentDAO();
    private TutorDAO tutorDAO = new TutorDAO();
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        
        User user = userDAO.login(email, password);
        
        if (user != null) {
            HttpSession session = request.getSession();
            session.setAttribute("user", user);
            
            if (user.getUserType().equals("STUDENT")) {
                Student student = studentDAO.getStudentByUserId(user.getId());
                session.setAttribute("student", student);
                response.sendRedirect("StudentDashboardServlet");
            } else if (user.getUserType().equals("TUTOR")) {
                Tutor tutor = tutorDAO.getTutorByUserId(user.getId());
                session.setAttribute("tutor", tutor);
                response.sendRedirect("TutorDashboardServlet");
            }
        } else {
            response.sendRedirect("login.jsp?error=invalid");
        }
    }
}