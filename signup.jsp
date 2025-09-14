<%@ page import="java.sql.Connection, java.sql.PreparedStatement, java.sql.SQLException" %>
<%@ page import="com.quizapp.util.DatabaseConnection" %>
<link rel="stylesheet" type="text/css" href="styles.css">
<html>
<head>
    <title>Signup</title>
</head>
<body>
    <h1>Signup</h1>

    <form method="post" action="signup.jsp">
        <label>Username:</label>
        <input type="text" name="username" required><br><br>
        <label>Password:</label>
        <input type="password" name="password" required><br><br>
        <button type="submit">Sign Up</button>
    </form>

    <%
        String username = request.getParameter("username");
        String password = request.getParameter("password");

        if (username != null && password != null) {
            try (Connection connection = DatabaseConnection.getConnection()) {
                String sql = "INSERT INTO Users (username, password) VALUES (?, ?)";
                PreparedStatement statement = connection.prepareStatement(sql);
                statement.setString(1, username);
                statement.setString(2, password);
                int rows = statement.executeUpdate();

                if (rows > 0) {
                    out.println("<p>Signup successful! <a href='login.jsp'>Login here</a></p>");
                } else {
                    out.println("<p>Signup failed. Please try again.</p>");
                }
            } catch (SQLException e) {
                e.printStackTrace();
                out.println("<p>Error: " + e.getMessage() + "</p>");
            }
        }
    %>
</body>
</html>
