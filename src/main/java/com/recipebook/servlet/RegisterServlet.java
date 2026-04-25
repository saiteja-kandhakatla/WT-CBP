package com.recipebook.servlet;

import com.recipebook.util.DBConnection;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

public class RegisterServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String username = request.getParameter("username");
        String password = request.getParameter("password");

        if (username == null || password == null || username.isBlank() || password.isBlank()) {
            response.sendRedirect("register.jsp?error=Please+enter+all+fields");
            return;
        }

        try (Connection connection = DBConnection.getConnection()) {
            if (userExists(connection, username.trim())) {
                response.sendRedirect("register.jsp?error=Username+already+exists");
                return;
            }

            String query = "INSERT INTO users (username, password) VALUES (?, ?)";
            try (PreparedStatement statement = connection.prepareStatement(query)) {
                statement.setString(1, username.trim());
                statement.setString(2, password.trim());
                statement.executeUpdate();
            }

            response.sendRedirect("login.jsp?success=Registration+successful.+Please+login");
        } catch (SQLException e) {
            throw new ServletException("Unable to register user.", e);
        }
    }

    private boolean userExists(Connection connection, String username) throws SQLException {
        String query = "SELECT username FROM users WHERE username = ?";
        try (PreparedStatement statement = connection.prepareStatement(query)) {
            statement.setString(1, username);
            try (ResultSet resultSet = statement.executeQuery()) {
                return resultSet.next();
            }
        }
    }
}
