<%@page import="za.ac.tut.model.Booking"%>
<%@page import="za.ac.tut.model.Student"%>
<%@page import="za.ac.tut.model.User"%>
<%@page import="java.util.List"%>
<%@page import="java.text.SimpleDateFormat"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Student Dashboard</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; background: #f5f5f5; }
        .navbar { background: linear-gradient(135deg, #667eea, #764ba2); color: white; padding: 20px 40px; display: flex; justify-content: space-between; align-items: center; flex-wrap: wrap; }
        .logo { font-size: 24px; font-weight: bold; }
        .nav-links { display: flex; gap: 20px; }
        .nav-links a { color: white; text-decoration: none; padding: 8px 16px; border-radius: 8px; }
        .nav-links a:hover { background: rgba(255,255,255,0.2); }
        .container { max-width: 1200px; margin: 40px auto; padding: 0 20px; }
        .welcome-card { background: white; border-radius: 20px; padding: 30px; margin-bottom: 30px; box-shadow: 0 5px 15px rgba(0,0,0,0.1); }
        .stats { display: grid; grid-template-columns: repeat(auto-fit, minmax(200px, 1fr)); gap: 20px; margin-bottom: 30px; }
        .stat-card { background: white; border-radius: 15px; padding: 25px; text-align: center; box-shadow: 0 5px 15px rgba(0,0,0,0.1); }
        .stat-number { font-size: 36px; font-weight: bold; color: #667eea; }
        .section-title { font-size: 24px; margin-bottom: 20px; color: #333; }
        .booking-list { background: white; border-radius: 15px; overflow: hidden; }
        .booking-item { padding: 20px; border-bottom: 1px solid #eee; display: flex; justify-content: space-between; align-items: center; flex-wrap: wrap; }
        .booking-course { font-weight: bold; font-size: 18px; color: #333; }
        .booking-details { color: #666; margin-top: 5px; }
        .status { padding: 5px 15px; border-radius: 20px; font-size: 12px; font-weight: bold; }
        .status-CONFIRMED { background: #d4edda; color: #155724; }
        .status-PENDING { background: #fff3cd; color: #856404; }
        .price { font-weight: bold; color: #28a745; margin-left: 20px; }
        .btn-book { background: linear-gradient(135deg, #667eea, #764ba2); color: white; border: none; padding: 12px 30px; border-radius: 10px; cursor: pointer; text-decoration: none; display: inline-block; margin-top: 20px; }
        .empty-message { padding: 40px; text-align: center; color: #999; }
        @media (max-width: 768px) { .navbar { flex-direction: column; gap: 15px; text-align: center; } }
    </style>
</head>
<body>
    <% User user = (User) session.getAttribute("user");
       Student student = (Student) session.getAttribute("student");
       List<Booking> upcomingBookings = (List<Booking>) request.getAttribute("upcomingBookings");
       Integer totalBookings = (Integer) request.getAttribute("totalBookings");
       Integer completedSessions = (Integer) request.getAttribute("completedSessions");
       SimpleDateFormat sdf = new SimpleDateFormat("dd MMM yyyy, h:mm a");
       if (user == null) { response.sendRedirect("login.jsp?error=loginRequired"); return; } %>
    <div class="navbar">
        <div class="logo">📚 Tutor Platform</div>
        <div class="nav-links">
            <a href="StudentDashboardServlet">🏠 Dashboard</a>
            <a href="GetCoursesForBookingServlet">📖 Book Session</a>
            <a href="MyBookingsServlet">📅 My Bookings</a>
            <a href="logout.jsp">🚪 Logout</a>
        </div>
    </div>
    <div class="container">
        <div class="welcome-card">
            <h2>Welcome, <%= user.getFullName() %>! 🎓</h2>
            <p>Student: <%= student.getStudentNumber() %> | <%= student.getDepartment() %> | Year <%= student.getYearOfStudy() %></p>
        </div>
        <div class="stats">
            <div class="stat-card"><div class="stat-number"><%= totalBookings != null ? totalBookings : 0 %></div><div class="stat-label">Total Bookings</div></div>
            <div class="stat-card"><div class="stat-number"><%= completedSessions != null ? completedSessions : 0 %></div><div class="stat-label">Completed</div></div>
        </div>
        <h2 class="section-title">📅 Upcoming Sessions</h2>
        <div class="booking-list">
            <% if (upcomingBookings != null && !upcomingBookings.isEmpty()) { 
                for (Booking booking : upcomingBookings) { %>
                    <div class="booking-item">
                        <div><div class="booking-course">📖 <%= booking.getCourseName() %></div>
                        <div class="booking-details">👨‍🏫 <%= booking.getTutorName() %> | 📅 <%= sdf.format(booking.getSessionDate()) %> | ⏱️ <%= booking.getDurationHours() %>h</div></div>
                        <div><span class="status status-<%= booking.getStatus() %>"><%= booking.getStatus() %></span><span class="price">R<%= booking.getTotalPrice() %></span></div>
                    </div>
            <%   }
               } else { %>
                <div class="empty-message">📭 No upcoming sessions. <a href="GetCoursesForBookingServlet">Book now!</a></div>
            <% } %>
        </div>
        <div style="text-align: center; margin-top: 30px;"><a href="GetCoursesForBookingServlet" class="btn-book">➕ Book New Session</a></div>
    </div>
</body>
</html>