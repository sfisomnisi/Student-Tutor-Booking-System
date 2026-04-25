<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Complete Tutor Registration</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); min-height: 100vh; padding: 40px 20px; }
        .container { max-width: 500px; margin: 0 auto; background: white; border-radius: 20px; padding: 40px; }
        h1 { color: #333; margin-bottom: 10px; }
        .subtitle { color: #666; margin-bottom: 30px; }
        .form-group { margin-bottom: 20px; }
        label { display: block; margin-bottom: 8px; color: #333; font-weight: 500; }
        input { width: 100%; padding: 12px 15px; border: 2px solid #e0e0e0; border-radius: 10px; font-size: 16px; }
        .btn-submit { width: 100%; padding: 14px; background: linear-gradient(135deg, #667eea, #764ba2); color: white; border: none; border-radius: 10px; font-size: 16px; font-weight: bold; cursor: pointer; }
    </style>
</head>
<body>
    <div class="container">
        <h1>Complete Tutor Profile</h1>
        <p class="subtitle">Tell us about your expertise</p>
        <form action="CompleteTutorRegistrationServlet" method="POST">
            <input type="hidden" name="userId" value="<%= request.getParameter("userId") %>">
            <div class="form-group"><label>Qualification</label><input type="text" name="qualification" required placeholder="e.g., PhD CS"></div>
            <div class="form-group"><label>Specialization</label><input type="text" name="specialization" required placeholder="e.g., Programming"></div>
            <div class="form-group"><label>Hourly Rate (R)</label><input type="number" step="0.01" name="hourlyRate" required></div>
            <div class="form-group"><label>Years of Experience</label><input type="number" name="yearsOfExperience" required></div>
            <button type="submit" class="btn-submit">Complete Registration →</button>
        </form>
    </div>
</body>
</html>