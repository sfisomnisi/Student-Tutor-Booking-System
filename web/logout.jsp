<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Logout</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); min-height: 100vh; display: flex; align-items: center; justify-content: center; padding: 20px; }
        .logout-container { max-width: 500px; width: 100%; background: white; border-radius: 20px; overflow: hidden; text-align: center; }
        .logout-header { background: linear-gradient(135deg, #667eea, #764ba2); color: white; padding: 40px; }
        .logout-body { padding: 40px; }
        .logout-icon { font-size: 80px; margin-bottom: 20px; }
        .message { font-size: 18px; color: #333; margin-bottom: 30px; }
        .btn-login, .btn-home { display: inline-block; padding: 12px 30px; border-radius: 10px; text-decoration: none; margin: 10px; }
        .btn-login { background: linear-gradient(135deg, #667eea, #764ba2); color: white; }
        .btn-home { background: #6c757d; color: white; }
    </style>
</head>
<body>
    <% session.invalidate(); %>
    <div class="logout-container">
        <div class="logout-header"><h1>Goodbye! 👋</h1></div>
        <div class="logout-body">
            <div class="logout-icon">🚪</div>
            <div class="message">You have been successfully logged out.<br><br>Thank you for using Tutor Platform!</div>
            <a href="login.jsp" class="btn-login">🔑 Login Again</a>
            <a href="index.html" class="btn-home">🏠 Home</a>
        </div>
    </div>
</body>
</html>