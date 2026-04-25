<%
    String username = (String) session.getAttribute("username");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Online Recipe Book</title>
    <link rel="stylesheet" href="css/style.css">
    <script src="js/messages.js" defer></script>
</head>
<body>
<header class="site-header">
    <nav class="navbar">
        <div class="brand">Recipe Book</div>
        <div class="nav-links">
            <a href="index.jsp">Home</a>
            <a href="RecipeServlet?action=list">View Recipes</a>
            <% if (username == null) { %>
            <a href="register.jsp">Register</a>
            <a href="login.jsp">Login</a>
            <% } else { %>
            <a href="add_recipe.jsp">Add Recipe</a>
            <span class="user-chip">Signed in as <strong><%= username %></strong></span>
            <a href="LogoutServlet">Logout</a>
            <% } %>
        </div>
    </nav>
</header>

<main class="hero-layout">
    <section class="hero-copy">
        <div class="message" id="page-message" hidden></div>
        <p class="eyebrow">Web Technologies Lab Project</p>
        <h1>Store, discover, and share your favorite recipes online.</h1>
        <p class="lead">
            Keep all your cooking ideas in one place with a simple full-stack recipe management system
            powered by HTML, CSS, Java Servlets, JDBC, and MySQL.
        </p>
        <div class="cta-row">
            <% if (username == null) { %>
            <a class="button primary" href="register.jsp">Create Account</a>
            <% } else { %>
            <a class="button primary" href="add_recipe.jsp">Add New Recipe</a>
            <% } %>
            <a class="button secondary" href="RecipeServlet?action=list">Browse Recipes</a>
        </div>
    </section>

    <section class="hero-card">
        <h2><%= username == null ? "What you can do" : "Welcome back, " + username %></h2>
        <ul class="feature-list">
            <li>Create a user account</li>
            <li>Login securely with your credentials</li>
            <li>Add new recipes with ingredients and instructions</li>
            <li>View all recipes stored in the database</li>
            <li>Logout after your session</li>
        </ul>
    </section>
</main>
</body>
</html>
