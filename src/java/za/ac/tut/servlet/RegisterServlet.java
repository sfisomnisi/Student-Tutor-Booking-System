package za.ac.tut.servlet;

import za.ac.tut.dao.UserDAO;
import za.ac.tut.dao.StudentDAO;
import za.ac.tut.model.User;
import za.ac.tut.model.Student;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

public class RegisterServlet extends HttpServlet {
    
    private UserDAO userDAO = new UserDAO();
    private StudentDAO studentDAO = new StudentDAO();
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String fullName = request.getParameter("fullName");
        String phoneNumber = request.getParameter("phoneNumber");
        String userType = request.getParameter("userType");
        
        if (userDAO.emailExists(email)) {
            response.sendRedirect("register.jsp?error=emailExists");
            return;
        }
        
        User user = new User(email, password, fullName, phoneNumber, userType);
        int userId = userDAO.createUser(user);
        
        if (userType.equals("STUDENT")) {
            String studentNumber = "STU" + System.currentTimeMillis();
            Student student = new Student(studentNumber, "Not Specified", 1, userId);
            studentDAO.createStudent(student);
            
            request.setAttribute("fullName", fullName);
            request.setAttribute("userType", userType);
            request.getRequestDispatcher("register_outcome.jsp").forward(request, response);
            
        } else if (userType.equals("TUTOR")) {
            response.sendRedirect("register_tutor.jsp?userId=" + userId);
        }
    }
}