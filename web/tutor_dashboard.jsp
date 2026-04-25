<%@page import="za.ac.tut.model.Booking"%>
<%@page import="za.ac.tut.model.Tutor"%>
<%@page import="za.ac.tut.model.User"%>
<%@page import="java.util.List"%>
<%@page import="java.math.BigDecimal"%>
<%@page import="java.text.SimpleDateFormat"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Tutor Dashboard</title>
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
        .requests-section { background: white; border-radius: 15px; padding: 20px; }
        .booking-request { border: 1px solid #e0e0e0; border-radius: 10px; padding: 20px; margin-bottom: 15px; }
        .request-header { display: flex; justify-content: space-between; align-items: center; margin-bottom: 15px; flex-wrap: wrap; }
        .student-name { font-weight: bold; font-size: 18px; color: #333; }
        .request-actions { display: flex; gap: 10px; }
        .btn-accept { background: #28a745; color: white; border: none; padding: 8px 20px; border-radius: 5px; cursor: pointer; }
        .btn-reject { background: #dc3545; color: white; border: none; padding: 8px 20px; border-radius: 5px; cursor: pointer; }
        .request-details { color: #666; line-height: 1.8; }
        .empty-message { text-align: center; padding: 40px; color: #999; }
        @media (max-width: 768px) { .navbar { flex-direction: column; gap: 15px; text-align: center; } }
    </style>
</head>
<body>
    <% User user = (User) session.getAttribute("user");
       Tutor tutor = (Tutor) session.getAttribute("tutor");
       List<Booking> pendingRequests = (List<Booking>) request.getAttribute("pendingRequests");
       Long totalSessions = (Long) request.getAttribute("totalSessions");
       Double averageRating = (Double) request.getAttribute("averageRating");
       BigDecimal totalEarnings = (BigDecimal) request.getAttribute("totalEarnings");
       SimpleDateFormat sdf = new SimpleDateFormat("dd MMM yyyy, h:mm a");
       if (user == null) { response.sendRedirect("login.jsp?error=loginRequired"); return; } %>
    <div class="navbar">
        <div class="logo">📚 Tutor Platform</div>
        <div class="nav-links"><a href="TutorDashboardServlet">🏠 Dashboard</a><a href="logout.jsp">🚪 Logout</a></div>
    </div>
    <div class="container">
        <div class="welcome-card">
            <h2>Welcome, Tutor <%= user.getFullName() %>! 👨‍🏫</h2>
            <p><%= tutor.getSpecialization() %> | <%= tutor.getYearsOfExperience() %> years | R<%= tutor.getHourlyRate() %>/hour</p>
        </div>
        <div class="stats">
            <div class="stat-card"><div class="stat-number"><%= totalSessions != null ? totalSessions : 0 %></div><div class="stat-label">Total Sessions</div></div>
            <div class="stat-card"><div class="stat-number">⭐ <%= averageRating != null ? String.format("%.1f", averageRating) : "0.0" %></div><div class="stat-label">Rating</div></div>
            <div class="stat-card"><div class="stat-number">R<%= totalEarnings != null ? totalEarnings : "0" %></div><div class="stat-label">Earnings</div></div>
        </div>
        <h2 class="section-title">📋 Pending Requests</h2>
        <div class="requests-section">
            <% if (pendingRequests != null && !pendingRequests.isEmpty()) { 
                for (Booking booking : pendingRequests) { %>
                    <div class="booking-request">
                        <div class="request-header">
                            <span class="student-name">🎓 <%= booking.getStudentName() %></span>
                            <div class="request-actions">
                                <form action="UpdateBookingStatusServlet" method="POST" style="display: inline;">
                                    <input type="hidden" name="bookingId" value="<%= booking.getId() %>">
                                    <input type="hidden" name="status" value="CONFIRMED">
                                    <button type="submit" class="btn-accept">✅ Accept</button>
                                </form>
                                <form action="UpdateBookingStatusServlet" method="POST" style="display: inline;">
                                    <input type="hidden" name="bookingId" value="<%= booking.getId() %>">
                                    <input type="hidden" name="status" value="CANCELLED">
                                    <button type="submit" class="btn-reject">❌ Reject</button>
                                </form>
                            </div>
                        </div>
                        <div class="request-details">
                            <div>📖 <%= booking.getCourseName() %> (<%= booking.getCourseCode() %>)</div>
                            <div>📅 <%= sdf.format(booking.getSessionDate()) %></div>
                            <div>⏱️ <%= booking.getDurationHours() %> hours</div>
                            <div>💰 R<%= booking.getTotalPrice() %></div>
                            <div>📝 <%= booking.getTopic() %></div>
                            <% if (booking.getNotes() != null && !booking.getNotes().isEmpty()) { %>
                                <div>💬 <%= booking.getNotes() %></div>
                            <% } %>
                        </div>
                    </div>
            <%   }
               } else { %>
                <div class="empty-message">📭 No pending requests.</div>
            <% } %>
        </div>
    </div>
</body>
</html>