<%@page import="za.ac.tut.model.Booking"%>
<%@page import="java.text.SimpleDateFormat"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Booking Confirmed</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); min-height: 100vh; display: flex; align-items: center; justify-content: center; padding: 20px; }
        .outcome-container { max-width: 600px; width: 100%; background: white; border-radius: 20px; overflow: hidden; }
        .outcome-header { background: linear-gradient(135deg, #667eea, #764ba2); color: white; padding: 30px; text-align: center; }
        .outcome-body { padding: 30px; }
        .success-icon { text-align: center; font-size: 60px; margin-bottom: 20px; }
        .message { text-align: center; font-size: 16px; color: #28a745; margin-bottom: 20px; }
        .booking-details { background: #f8f9fa; border-radius: 15px; padding: 20px; margin: 20px 0; }
        .detail-row { display: flex; padding: 10px 0; border-bottom: 1px solid #e0e0e0; }
        .detail-label { font-weight: bold; width: 120px; color: #555; }
        .detail-value { flex: 1; color: #333; }
        .status-badge { display: inline-block; padding: 5px 15px; border-radius: 20px; font-size: 12px; font-weight: bold; background: #fff3cd; color: #856404; }
        .buttons { text-align: center; margin-top: 30px; }
        .btn { display: inline-block; padding: 12px 25px; margin: 5px; border-radius: 10px; text-decoration: none; font-weight: bold; }
        .btn-primary { background: linear-gradient(135deg, #667eea, #764ba2); color: white; }
        .btn-secondary { background: #6c757d; color: white; }
    </style>
</head>
<body>
    <div class="outcome-container">
        <div class="outcome-header"><h1>Session Booked! 📚</h1></div>
        <div class="outcome-body">
            <div class="success-icon">✅</div>
            <div class="message">Your booking request has been sent to the tutor!</div>
            <% Booking booking = (Booking) request.getAttribute("booking");
               SimpleDateFormat sdf = new SimpleDateFormat("EEEE, MMMM d, yyyy 'at' h:mm a");
               if (booking != null) { %>
                <div class="booking-details">
                    <div class="detail-row"><div class="detail-label">📖 Course:</div><div class="detail-value"><%= booking.getCourseName() %></div></div>
                    <div class="detail-row"><div class="detail-label">👨‍🏫 Tutor:</div><div class="detail-value"><%= booking.getTutorName() %></div></div>
                    <div class="detail-row"><div class="detail-label">📅 Date:</div><div class="detail-value"><%= sdf.format(booking.getSessionDate()) %></div></div>
                    <div class="detail-row"><div class="detail-label">⏱️ Duration:</div><div class="detail-value"><%= booking.getDurationHours() %> hours</div></div>
                    <div class="detail-row"><div class="detail-label">💰 Total:</div><div class="detail-value">R<%= booking.getTotalPrice() %></div></div>
                    <div class="detail-row"><div class="detail-label">📝 Topic:</div><div class="detail-value"><%= booking.getTopic() %></div></div>
                    <div class="detail-row"><div class="detail-label">📌 Status:</div><div class="detail-value"><span class="status-badge"><%= booking.getStatus() %></span></div></div>
                </div>
            <% } %>
            <div class="buttons">
                <a href="StudentDashboardServlet" class="btn btn-primary">📊 Dashboard</a>
                <a href="GetCoursesForBookingServlet" class="btn btn-primary">📖 Book Another</a>
                <a href="MyBookingsServlet" class="btn btn-secondary">📅 My Bookings</a>
            </div>
        </div>
    </div>
</body>
</html>