<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Registration Successful</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); min-height: 100vh; display: flex; align-items: center; justify-content: center; padding: 20px; }
        .outcome-container { max-width: 500px; width: 100%; background: white; border-radius: 20px; overflow: hidden; text-align: center; }
        .outcome-header { background: linear-gradient(135deg, #667eea, #764ba2); color: white; padding: 40px; }
        .outcome-body { padding: 40px; }
        .success-icon { font-size: 80px; margin-bottom: 20px; }
        .message { font-size: 18px; color: #333; margin-bottom: 30px; line-height: 1.6; }
        .btn-menu { display: inline-block; padding: 12px 30px; background: linear-gradient(135deg, #667eea, #764ba2); color: white; text-decoration: none; border-radius: 10px; margin: 10px; }
    </style>
</head>
<body>
    <div class="outcome-container">
        <div class="outcome-header"><h1>Registration Successful! 🎉</h1></div>
        <div class="outcome-body">
            <div class="success-icon">✅</div>
            <div class="message">
                <% String fullName = (String) request.getAttribute("fullName");
                   String userType = (String) request.getAttribute("userType"); %>
                <p>Welcome <b><%= fullName %></b>!</p>
                <p>You have successfully registered as a <b><%= userType %></b>.</p>
                <p>You can now login to access your dashboard.</p>
            </div>
            <a href="login.jsp" class="btn-menu">🔑 Login Now</a>
            <a href="index.html" class="btn-menu">🏠 Home</a>
        </div>
    </div>
</body>
</html>