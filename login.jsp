<%@ page import="java.sql.Connection, java.sql.PreparedStatement, java.sql.ResultSet" %>
<%@ page import="javax.servlet.http.HttpSession" %>
<%@ page import="com.quizapp.util.DatabaseConnection" %>
<link rel="stylesheet" type="text/css" href="styles.css">
<html>
<head>
    <title>Login</title>
</head>
<body>
    <h1>Login</h1>

    <form method="post" action="login.jsp">
        <label>Username:</label>
        <input type="text" name="username" required><br><br>
        <label>Password:</label>
        <input type="password" name="password" required><br><br>
        <button type="submit">Login</button>
    </form>

    <%
        String username = request.getParameter("username");
        String password = request.getParameter("password");

        if (username != null && password != null) {
            try (Connection connection = DatabaseConnection.getConnection()) {
                String sql = "SELECT user_id FROM Users WHERE username = ? AND password = ?";
                PreparedStatement statement = connection.prepareStatement(sql);
                statement.setString(1, username);
                statement.setString(2, password);
                ResultSet resultSet = statement.executeQuery();

                if (resultSet.next()) {
                    // Valid user, create session
                    HttpSession userSession = request.getSession();
                    session.setAttribute("username", username);
                    session.setAttribute("user_id", resultSet.getInt("user_id"));

                    response.sendRedirect("questions.jsp");
                } else {
                    out.println("<p>Invalid username or password. Please try again.</p>");
                }
            } catch (Exception e) {
                e.printStackTrace();
                out.println("<p>Error: " + e.getMessage() + "</p>");
            }
        }
    %>
</body>
</html>
