<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Register</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); min-height: 100vh; display: flex; align-items: center; justify-content: center; padding: 20px; }
        .register-container { max-width: 500px; width: 100%; background: white; border-radius: 20px; overflow: hidden; }
        .register-header { background: linear-gradient(135deg, #667eea, #764ba2); color: white; padding: 30px; text-align: center; }
        .register-form { padding: 40px; }
        .form-group { margin-bottom: 20px; }
        label { display: block; margin-bottom: 8px; color: #333; font-weight: 500; }
        input { width: 100%; padding: 12px 15px; border: 2px solid #e0e0e0; border-radius: 10px; font-size: 16px; }
        .user-type { display: flex; gap: 20px; margin-top: 10px; }
        .user-type label { display: flex; align-items: center; gap: 8px; cursor: pointer; }
        .btn-register { width: 100%; padding: 14px; background: linear-gradient(135deg, #667eea, #764ba2); color: white; border: none; border-radius: 10px; font-size: 16px; font-weight: bold; cursor: pointer; }
        .login-link { text-align: center; margin-top: 20px; color: #666; }
        .login-link a { color: #667eea; text-decoration: none; }
        .error-message { background: #fee; color: #c33; padding: 10px; border-radius: 8px; margin-bottom: 20px; text-align: center; }
    </style>
</head>
<body>
    <div class="register-container">
        <div class="register-header"><h1>✏️ Create Account</h1><p>Join our learning community today</p></div>
        <div class="register-form">
            <% String error = request.getParameter("error");
               if (error != null && error.equals("emailExists")) { %>
                <div class="error-message">⚠️ Email already exists!</div>
            <% } %>
            <form action="RegisterServlet" method="POST">
                <div class="form-group"><label>📧 Email</label><input type="email" name="email" required></div>
                <div class="form-group"><label>🔒 Password</label><input type="password" name="password" required></div>
                <div class="form-group"><label>👤 Full Name</label><input type="text" name="fullName" required></div>
                <div class="form-group"><label>📞 Phone</label><input type="tel" name="phoneNumber"></div>
                <div class="form-group">
                    <label>Register as:</label>
                    <div class="user-type">
                        <label><input type="radio" name="userType" value="STUDENT" checked> 🎓 Student</label>
                        <label><input type="radio" name="userType" value="TUTOR"> 👨‍🏫 Tutor</label>
                    </div>
                </div>
                <button type="submit" class="btn-register">Register →</button>
            </form>
            <div class="login-link">Already have an account? <a href="login.jsp">Login here</a></div>
        </div>
    </div>
</body>
</html>