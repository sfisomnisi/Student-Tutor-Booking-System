<%@page import="za.ac.tut.model.Course"%>
<%@page import="za.ac.tut.model.User"%>
<%@page import="java.util.List"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Book Session</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; background: #f5f5f5; }
        .navbar { background: linear-gradient(135deg, #667eea, #764ba2); color: white; padding: 20px 40px; display: flex; justify-content: space-between; align-items: center; flex-wrap: wrap; }
        .logo { font-size: 24px; font-weight: bold; }
        .nav-links { display: flex; gap: 20px; }
        .nav-links a { color: white; text-decoration: none; padding: 8px 16px; border-radius: 8px; }
        .nav-links a:hover { background: rgba(255,255,255,0.2); }
        .container { max-width: 800px; margin: 40px auto; padding: 0 20px; }
        .booking-card { background: white; border-radius: 20px; padding: 40px; box-shadow: 0 10px 30px rgba(0,0,0,0.1); }
        .booking-header { text-align: center; margin-bottom: 30px; }
        .form-group { margin-bottom: 25px; }
        label { display: block; margin-bottom: 8px; color: #333; font-weight: 500; }
        select, input, textarea { width: 100%; padding: 12px 15px; border: 2px solid #e0e0e0; border-radius: 10px; font-size: 16px; }
        .btn-submit { width: 100%; padding: 14px; background: linear-gradient(135deg, #667eea, #764ba2); color: white; border: none; border-radius: 10px; font-size: 16px; font-weight: bold; cursor: pointer; }
        .price-display { background: #f0f0f0; padding: 15px; border-radius: 10px; margin: 20px 0; text-align: center; }
        .price-display span { font-size: 24px; font-weight: bold; color: #28a745; }
    </style>
    <script>
        function loadTutors() {
            var courseId = document.getElementById("course").value;
            var tutorSelect = document.getElementById("tutor");
            if (courseId) {
                fetch("GetTutorsForCourseServlet?courseId=" + courseId)
                    .then(response => response.json())
                    .then(data => {
                        tutorSelect.innerHTML = '<option value="">-- Select a tutor --</option>';
                        data.forEach(tutor => {
                            var option = document.createElement("option");
                            option.value = tutor.id;
                            option.text = tutor.name + " (Rating: " + tutor.rating + "⭐) - R" + tutor.hourlyRate + "/hour";
                            option.setAttribute("data-rate", tutor.hourlyRate);
                            tutorSelect.appendChild(option);
                        });
                    });
            } else {
                tutorSelect.innerHTML = '<option value="">-- Select a course first --</option>';
            }
        }
        function calculatePrice() {
            var tutorSelect = document.getElementById("tutor");
            var selectedOption = tutorSelect.options[tutorSelect.selectedIndex];
            var rate = selectedOption.getAttribute("data-rate");
            var duration = document.getElementById("durationHours").value;
            if (rate && duration) {
                var total = parseFloat(rate) * parseInt(duration);
                document.getElementById("totalPrice").innerHTML = "R" + total.toFixed(2);
                document.getElementById("totalPriceInput").value = total;
            }
        }
    </script>
</head>
<body>
    <% User user = (User) session.getAttribute("user");
       List<Course> courses = (List<Course>) request.getAttribute("courses");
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
        <div class="booking-card">
            <div class="booking-header"><h1>📖 Book a Session</h1></div>
            <form action="BookSessionServlet" method="POST">
                <div class="form-group">
                    <label>📚 Course</label>
                    <select name="courseId" id="course" required onchange="loadTutors()">
                        <option value="">-- Select a course --</option>
                        <% if (courses != null) { for (Course c : courses) { %>
                            <option value="<%= c.getId() %>"><%= c.getCourseCode() %> - <%= c.getCourseName() %> (R<%= c.getDefaultPrice() %>/hr)</option>
                        <% } } %>
                    </select>
                </div>
                <div class="form-group">
                    <label>👨‍🏫 Tutor</label>
                    <select name="tutorId" id="tutor" required onchange="calculatePrice()">
                        <option value="">-- Select a course first --</option>
                    </select>
                </div>
                <div class="form-group">
                    <label>📅 Date & Time</label>
                    <input type="datetime-local" name="sessionDate" required>
                </div>
                <div class="form-group">
                    <label>⏱️ Duration</label>
                    <select name="durationHours" id="durationHours" required onchange="calculatePrice()">
                        <option value="1">1 hour</option><option value="2">2 hours</option>
                        <option value="3">3 hours</option><option value="4">4 hours</option>
                    </select>
                </div>
                <div class="form-group">
                    <label>📝 Topic</label>
                    <input type="text" name="topic" required placeholder="What topic do you need help with?">
                </div>
                <div class="form-group">
                    <label>💬 Notes</label>
                    <textarea name="notes" placeholder="Additional notes..."></textarea>
                </div>
                <div class="price-display">💰 Total: <span id="totalPrice">R0.00</span><input type="hidden" name="totalPrice" id="totalPriceInput" value="0"></div>
                <button type="submit" class="btn-submit">✅ Confirm Booking</button>
            </form>
        </div>
    </div>
</body>
</html>