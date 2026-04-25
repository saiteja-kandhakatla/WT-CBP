<%
    String username = (String) session.getAttribute("username");
    if (username != null) {
        response.sendRedirect("index.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Login | Recipe Book</title>
    <link rel="stylesheet" href="css/style.css">
    <script src="js/messages.js" defer></script>
</head>
<body class="form-page">
<div class="form-shell">
    <div class="form-card">
        <div class="message" id="page-message" hidden></div>
        <h1>Login</h1>
        <p>Enter your account details to continue.</p>
        <form action="LoginServlet" method="post">
            <label for="username">Username</label>
            <input type="text" id="username" name="username" placeholder="Enter username" required>

            <label for="password">Password</label>
            <input type="password" id="password" name="password" placeholder="Enter password" required>

            <button type="submit" class="button primary full-width">Login</button>
        </form>
        <p class="form-footer">New user? <a href="register.jsp">Register here</a></p>
    </div>
</div>
</body>
</html>
