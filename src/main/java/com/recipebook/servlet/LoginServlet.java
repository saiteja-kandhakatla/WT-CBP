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

public class LoginServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String username = request.getParameter("username");
        String password = request.getParameter("password");

        if (username == null || password == null || username.isBlank() || password.isBlank()) {
            response.sendRedirect("login.jsp?error=Please+enter+username+and+password");
            return;
        }

        String query = "SELECT username FROM users WHERE username = ? AND password = ?";
        try (Connection connection = DBConnection.getConnection();
             PreparedStatement statement = connection.prepareStatement(query)) {
            statement.setString(1, username.trim());
            statement.setString(2, password.trim());

            try (ResultSet resultSet = statement.executeQuery()) {
                if (resultSet.next()) {
                    HttpSession session = request.getSession();
                    session.setAttribute("username", username.trim());
                    response.sendRedirect("index.jsp?success=Welcome+" + username.trim());
                } else {
                    response.sendRedirect("login.jsp?error=Invalid+username+or+password");
                }
            }
        } catch (SQLException e) {
            throw new ServletException("Unable to login user.", e);
        }
    }
}
