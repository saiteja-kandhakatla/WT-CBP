# Online Recipe Book Website

This is a Java web application built for a Web Technologies Lab project. It allows users to register, login, add recipes, view recipes, and logout using Java Servlets, JDBC, HTML/CSS, and MySQL.

## Features

- User registration
- User login and logout
- Add recipe with title, ingredients, and instructions
- View all recipes from the database
- Session-based access for adding recipes

## Tech Stack

- HTML
- CSS
- Java Servlets
- JDBC
- MySQL
- Maven

## Project Structure

- `src/main/webapp/index.html` - Home page
- `src/main/webapp/login.html` - Login page
- `src/main/webapp/register.html` - Register page
- `src/main/webapp/add_recipe.html` - Add recipe page
- `src/main/webapp/recipes.jsp` - View recipes page
- `src/main/java/com/recipebook/servlet` - All servlet classes
- `src/main/java/com/recipebook/util/DBConnection.java` - MySQL connection helper
- `src/main/webapp/WEB-INF/web.xml` - Servlet configuration
- `database.sql` - Database and table creation script

## Setup Steps

1. Create the MySQL database and tables by running `database.sql`.
2. Update database username and password in `src/main/java/com/recipebook/util/DBConnection.java` if needed.
3. Build the project with Maven:

```bash
mvn clean package
```

4. Deploy the generated WAR file from `target/online-recipe-book.war` to Apache Tomcat.
5. Open the app in the browser using your Tomcat URL.

## Default Database Settings

- Database name: `recipe_book`
- JDBC URL: `jdbc:mysql://localhost:3306/recipe_book`
- Username: `root`
- Password: `root`

## Suggested Improvements

- Encrypt passwords before storing them
- Add recipe categories and search
- Add edit and delete recipe options
- Allow image uploads
- Add admin dashboard
