<%@ page import="java.util.List" %>
<%@ page import="com.recipebook.servlet.RecipeServlet.RecipeView" %>
<%
    String username = (String) session.getAttribute("username");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Recipes | Recipe Book</title>
    <link rel="stylesheet" href="css/style.css">
    <script src="js/messages.js" defer></script>
</head>
<body class="recipes-page">
<header class="site-header">
    <nav class="navbar">
        <div class="brand">Recipe Book</div>
        <div class="nav-links">
            <a href="index.jsp">Home</a>
            <a href="RecipeServlet?action=list">View Recipes</a>
            <% if (username == null) { %>
            <a href="login.jsp">Login</a>
            <a href="register.jsp">Register</a>
            <% } else { %>
            <a href="add_recipe.jsp">Add Recipe</a>
            <span class="user-chip">Signed in as <strong><%= username %></strong></span>
            <a href="LogoutServlet">Logout</a>
            <% } %>
        </div>
    </nav>
</header>

<main class="recipes-layout">
    <section class="section-heading">
        <div class="message" id="page-message" hidden></div>
        <p class="eyebrow">Recipe Collection</p>
        <h1>Browse all saved recipes</h1>
        <p class="lead">Every recipe added through the form is displayed here from the MySQL database.</p>
    </section>

    <section class="recipe-grid">
        <%
            List<RecipeView> recipes = (List<RecipeView>) request.getAttribute("recipes");
            if (recipes == null || recipes.isEmpty()) {
        %>
        <div class="empty-state">
            <h2>No recipes found</h2>
            <p>Add your first recipe to start building the collection.</p>
            <a class="button primary" href="<%= username == null ? "login.jsp" : "add_recipe.jsp" %>">
                <%= username == null ? "Login to Add" : "Add Recipe" %>
            </a>
        </div>
        <%
            } else {
                for (RecipeView recipe : recipes) {
        %>
        <article class="recipe-card">
            <span class="recipe-id">Recipe #<%= recipe.getId() %></span>
            <h2><%= recipe.getTitle() %></h2>
            <div class="recipe-block">
                <h3>Ingredients</h3>
                <p><%= recipe.getIngredients().replace("\n", "<br>") %></p>
            </div>
            <div class="recipe-block">
                <h3>Instructions</h3>
                <p><%= recipe.getInstructions().replace("\n", "<br>") %></p>
            </div>
            <p class="recipe-meta">Added by <strong><%= recipe.getCreatedBy() %></strong></p>
        </article>
        <%
                }
            }
        %>
    </section>
</main>
</body>
</html>
