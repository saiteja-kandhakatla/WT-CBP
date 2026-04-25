package com.recipebook.servlet;

import com.recipebook.util.DBConnection;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class RecipeServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getParameter("action");
        if ("list".equalsIgnoreCase(action)) {
            listRecipes(request, response);
            return;
        }
        response.sendRedirect("index.jsp");
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("username") == null) {
            response.sendRedirect("login.jsp?error=Please+login+to+add+a+recipe");
            return;
        }

        String title = request.getParameter("title");
        String ingredients = request.getParameter("ingredients");
        String instructions = request.getParameter("instructions");
        String createdBy = (String) session.getAttribute("username");

        if (title == null || ingredients == null || instructions == null
                || title.isBlank() || ingredients.isBlank() || instructions.isBlank()) {
            response.sendRedirect("add_recipe.jsp?error=Please+fill+all+recipe+fields");
            return;
        }

        String query = "INSERT INTO recipes (title, ingredients, instructions, created_by) VALUES (?, ?, ?, ?)";
        try (Connection connection = DBConnection.getConnection();
             PreparedStatement statement = connection.prepareStatement(query)) {
            statement.setString(1, title.trim());
            statement.setString(2, ingredients.trim());
            statement.setString(3, instructions.trim());
            statement.setString(4, createdBy);
            statement.executeUpdate();

            response.sendRedirect("RecipeServlet?action=list&success=Recipe+added+successfully");
        } catch (SQLException e) {
            throw new ServletException("Unable to save recipe.", e);
        }
    }

    private void listRecipes(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        List<RecipeView> recipes = new ArrayList<>();
        String query = "SELECT id, title, ingredients, instructions, created_by FROM recipes ORDER BY id DESC";

        try (Connection connection = DBConnection.getConnection();
             PreparedStatement statement = connection.prepareStatement(query);
             ResultSet resultSet = statement.executeQuery()) {
            while (resultSet.next()) {
                recipes.add(new RecipeView(
                        resultSet.getInt("id"),
                        resultSet.getString("title"),
                        resultSet.getString("ingredients"),
                        resultSet.getString("instructions"),
                        resultSet.getString("created_by")
                ));
            }
        } catch (SQLException e) {
            throw new ServletException("Unable to load recipes.", e);
        }

        request.setAttribute("recipes", recipes);
        request.getRequestDispatcher("/recipes.jsp").forward(request, response);
    }

    public static class RecipeView {
        private final int id;
        private final String title;
        private final String ingredients;
        private final String instructions;
        private final String createdBy;

        public RecipeView(int id, String title, String ingredients, String instructions, String createdBy) {
            this.id = id;
            this.title = title;
            this.ingredients = ingredients;
            this.instructions = instructions;
            this.createdBy = createdBy;
        }

        public int getId() {
            return id;
        }

        public String getTitle() {
            return title;
        }

        public String getIngredients() {
            return ingredients;
        }

        public String getInstructions() {
            return instructions;
        }

        public String getCreatedBy() {
            return createdBy;
        }
    }
}
