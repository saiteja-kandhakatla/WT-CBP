<%
    String username = (String) session.getAttribute("username");
    if (username == null) {
        response.sendRedirect("login.jsp?error=Please+login+to+add+a+recipe");
        return;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Add Recipe | Recipe Book</title>
    <link rel="stylesheet" href="css/style.css">
    <script src="js/messages.js" defer></script>
</head>
<body class="form-page">
<div class="form-shell wide">
    <div class="form-card">
        <div class="message" id="page-message" hidden></div>
        <h1>Add Recipe</h1>
        <p>Signed in as <strong><%= username %></strong>. Share your recipe below.</p>
        <form action="RecipeServlet" method="post">
            <label for="title">Recipe Title</label>
            <input type="text" id="title" name="title" placeholder="Example: Vegetable Biryani" required>

            <label for="ingredients">Ingredients</label>
            <textarea id="ingredients" name="ingredients" rows="6" placeholder="List ingredients here..." required></textarea>

            <label for="instructions">Cooking Instructions</label>
            <textarea id="instructions" name="instructions" rows="8" placeholder="Write the preparation steps here..." required></textarea>

            <button type="submit" class="button primary full-width">Save Recipe</button>
        </form>
    </div>
</div>
</body>
</html>
