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
    <title>Register | Recipe Book</title>
    <link rel="stylesheet" href="css/style.css">
    <script src="js/messages.js" defer></script>
</head>
<body class="form-page">
<div class="form-shell">
    <div class="form-card">
        <div class="message" id="page-message" hidden></div>
        <h1>Create Account</h1>
        <p>Register to save and manage recipes online.</p>
        <form action="RegisterServlet" method="post">
            <label for="username">Username</label>
            <input type="text" id="username" name="username" placeholder="Choose a username" required>

            <label for="password">Password</label>
            <input type="password" id="password" name="password" placeholder="Create a password" required>

            <button type="submit" class="button primary full-width">Register</button>
        </form>
        <p class="form-footer">Already have an account? <a href="login.jsp">Login here</a></p>
    </div>
</div>
</body>
</html>
