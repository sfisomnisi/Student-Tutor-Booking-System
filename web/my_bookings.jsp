<%@page import="za.ac.tut.model.Booking"%>
<%@page import="za.ac.tut.model.User"%>
<%@page import="java.util.List"%>
<%@page import="java.text.SimpleDateFormat"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>My Bookings</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; background: #f5f5f5; }
        .navbar { background: linear-gradient(135deg, #667eea, #764ba2); color: white; padding: 20px 40px; display: flex; justify-content: space-between; align-items: center; flex-wrap: wrap; }
        .logo { font-size: 24px; font-weight: bold; }
        .nav-links { display: flex; gap: 20px; }
        .nav-links a { color: white; text-decoration: none; padding: 8px 16px; border-radius: 8px; }
        .container { max-width: 1200px; margin: 40px auto; padding: 0 20px; }
        .filter-buttons { display: flex; gap: 10px; margin-bottom: 20px; flex-wrap: wrap; }
        .filter-btn { padding: 8px 20px; border: 2px solid #667eea; background: white; color: #667eea; border-radius: 20px; cursor: pointer; }
        .filter-btn.active, .filter-btn:hover { background: #667eea; color: white; }
        .bookings-grid { display: grid; gap: 20px; }
        .booking-card { background: white; border-radius: 15px; overflow: hidden; box-shadow: 0 5px 15px rgba(0,0,0,0.1); }
        .booking-header { background: linear-gradient(135deg, #667eea, #764ba2); color: white; padding: 15px 20px; display: flex; justify-content: space-between; align-items: center; flex-wrap: wrap; }
        .booking-course { font-weight: bold; font-size: 18px; }
        .booking-status { padding: 5px 15px; border-radius: 20px; font-size: 12px; font-weight: bold; }
        .status-PENDING { background: #ffc107; color: #856404; }
        .status-CONFIRMED { background: #28a745; color: white; }
        .status-COMPLETED { background: #17a2b8; color: white; }
        .status-CANCELLED { background: #dc3545; color: white; }
        .booking-body { padding: 20px; }
        .booking-info { display: grid; grid-template-columns: repeat(auto-fit, minmax(200px, 1fr)); gap: 15px; margin-bottom: 20px; }
        .info-item { display: flex; align-items: center; gap: 10px; color: #555; }
        .booking-topic { background: #f8f9fa; padding: 15px; border-radius: 10px; margin-top: 15px; }
        .empty-message { text-align: center; padding: 60px; background: white; border-radius: 15px; color: #999; }
    </style>
    <script>
        function filterBookings(status) {
            var cards = document.getElementsByClassName("booking-card");
            var btns = document.getElementsByClassName("filter-btn");
            for (var i = 0; i < btns.length; i++) btns[i].classList.remove("active");
            event.target.classList.add("active");
            for (var i = 0; i < cards.length; i++) {
                if (status === "ALL") cards[i].style.display = "block";
                else if (cards[i].getAttribute("data-status") === status) cards[i].style.display = "block";
                else cards[i].style.display = "none";
            }
        }
    </script>
</head>
<body>
    <% User user = (User) session.getAttribute("user");
       List<Booking> bookings = (List<Booking>) request.getAttribute("bookings");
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
        <div class="filter-buttons">
            <button class="filter-btn active" onclick="filterBookings('ALL')">All</button>
            <button class="filter-btn" onclick="filterBookings('PENDING')">Pending</button>
            <button class="filter-btn" onclick="filterBookings('CONFIRMED')">Confirmed</button>
            <button class="filter-btn" onclick="filterBookings('COMPLETED')">Completed</button>
            <button class="filter-btn" onclick="filterBookings('CANCELLED')">Cancelled</button>
        </div>
        <div class="bookings-grid">
            <% if (bookings != null && !bookings.isEmpty()) {
                for (Booking b : bookings) { %>
                    <div class="booking-card" data-status="<%= b.getStatus() %>">
                        <div class="booking-header">
                            <span class="booking-course">📖 <%= b.getCourseCode() %> - <%= b.getCourseName() %></span>
                            <span class="booking-status status-<%= b.getStatus() %>"><%= b.getStatus() %></span>
                        </div>
                        <div class="booking-body">
                            <div class="booking-info">
                                <div class="info-item"><span>👨‍🏫</span><span>Tutor: <%= b.getTutorName() %></span></div>
                                <div class="info-item"><span>📅</span><span><%= sdf.format(b.getSessionDate()) %></span></div>
                                <div class="info-item"><span>⏱️</span><span><%= b.getDurationHours() %> hours</span></div>
                                <div class="info-item"><span>💰</span><span>R<%= b.getTotalPrice() %></span></div>
                            </div>
                            <div class="booking-topic"><strong>📝 Topic:</strong><p><%= b.getTopic() %></p>
                            <% if (b.getNotes() != null && !b.getNotes().isEmpty()) { %>
                                <div><strong>💬 Notes:</strong><p><%= b.getNotes() %></p></div>
                            <% } %>
                            </div>
                        </div>
                    </div>
            <%   }
               } else { %>
                <div class="empty-message">📭 No bookings yet.<br><br><a href="GetCoursesForBookingServlet">Book your first session!</a></div>
            <% } %>
        </div>
    </div>
</body>
</html>