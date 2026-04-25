<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Login</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); min-height: 100vh; display: flex; align-items: center; justify-content: center; padding: 20px; }
        .login-container { max-width: 450px; width: 100%; background: white; border-radius: 20px; overflow: hidden; }
        .login-header { background: linear-gradient(135deg, #667eea, #764ba2); color: white; padding: 40px; text-align: center; }
        .login-form { padding: 40px; }
        .form-group { margin-bottom: 25px; }
        label { display: block; margin-bottom: 8px; color: #333; font-weight: 500; }
        input { width: 100%; padding: 14px 15px; border: 2px solid #e0e0e0; border-radius: 10px; font-size: 16px; }
        .btn-login { width: 100%; padding: 14px; background: linear-gradient(135deg, #667eea, #764ba2); color: white; border: none; border-radius: 10px; font-size: 16px; font-weight: bold; cursor: pointer; }
        .register-link { text-align: center; margin-top: 20px; color: #666; }
        .register-link a { color: #667eea; text-decoration: none; }
        .error-message { background: #fee; color: #c33; padding: 12px; border-radius: 8px; margin-bottom: 20px; text-align: center; }
    </style>
</head>
<body>
    <div class="login-container">
        <div class="login-header"><h1>🔐 Welcome Back</h1><p>Login to access your account</p></div>
        <div class="login-form">
            <% String error = request.getParameter("error");
               if (error != null && error.equals("invalid")) { %>
                <div class="error-message">⚠️ Invalid email or password!</div>
            <% } else if (error != null && error.equals("loginRequired")) { %>
                <div class="error-message">⚠️ Please login first!</div>
            <% } %>
            <form action="LoginServlet" method="POST">
                <div class="form-group"><label>📧 Email</label><input type="email" name="email" required></div>
                <div class="form-group"><label>🔒 Password</label><input type="password" name="password" required></div>
                <button type="submit" class="btn-login">Login →</button>
            </form>
            <div class="register-link">Don't have an account? <a href="register.jsp">Register here</a></div>
        </div>
    </div>
</body>
</html>