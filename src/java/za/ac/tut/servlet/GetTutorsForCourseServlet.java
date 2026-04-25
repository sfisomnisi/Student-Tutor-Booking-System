package za.ac.tut.servlet;

import za.ac.tut.dao.CourseDAO;
import za.ac.tut.model.Tutor;
import java.io.IOException;
import java.io.PrintWriter;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

public class GetTutorsForCourseServlet extends HttpServlet {
    
    private CourseDAO courseDAO = new CourseDAO();
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");
        PrintWriter out = response.getWriter();
        
        String courseIdStr = request.getParameter("courseId");
        
        if (courseIdStr != null && !courseIdStr.isEmpty()) {
            try {
                int courseId = Integer.parseInt(courseIdStr);
                List<Tutor> tutors = courseDAO.getTutorsForCourse(courseId);
                
                out.print("[");
                for (int i = 0; i < tutors.size(); i++) {
                    Tutor tutor = tutors.get(i);
                    if (i > 0) out.print(",");
                    out.print("{\"id\":" + tutor.getId() + 
                             ",\"name\":\"" + tutor.getUserFullName() + "\"" +
                             ",\"rating\":" + tutor.getRating() + 
                             ",\"hourlyRate\":" + tutor.getHourlyRate() + "}");
                }
                out.print("]");
            } catch (NumberFormatException e) {
                out.print("[]");
            }
        } else {
            out.print("[]");
        }
        out.flush();
    }
}