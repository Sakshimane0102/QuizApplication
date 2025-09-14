<%@ page import="java.sql.Connection, java.sql.PreparedStatement, java.sql.ResultSet" %>
<%@ page import="com.quizapp.util.DatabaseConnection" %>
<%@ page import="javax.servlet.http.HttpSession" %>
<link rel="stylesheet" type="text/css" href="styles.css">
<html>
<head>
    <title>Leader board</title>
</head>
<body>
    <h1>Leader board</h1>

    <table border="1">
        <tr>
            <th>Rank</th>
            <th>Username</th>
            <th>Score</th>
            <th>Date</th>
        </tr>
        <%
            try (Connection connection = DatabaseConnection.getConnection()) {
                String sql = "SELECT u.username, r.score, r.quiz_date " +
                             "FROM Results r " +
                             "JOIN Users u ON r.user_id = u.user_id " +
                             "ORDER BY r.score DESC, r.quiz_date ASC " +
                             "LIMIT 10";
                PreparedStatement statement = connection.prepareStatement(sql);
                ResultSet resultSet = statement.executeQuery();

                int rank = 1;
                while (resultSet.next()) {
                    String username = resultSet.getString("username");
                    int score = resultSet.getInt("score");
                    String quizDate = resultSet.getString("quiz_date");
        %>
        <tr>
            <td><%= rank++ %></td>
            <td><%= username %></td>
            <td><%= score %></td>
            <td><%= quizDate %></td>
        </tr>
        <%
                }
            } catch (Exception e) {
                e.printStackTrace();
                out.println("<p>Error: " + e.getMessage() + "</p>");
            }
        %>
        <%
    if (session == null || session.getAttribute("username") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
    </table>

    <form action="index.jsp" method="get">
        <button type="submit">Go Home</button>
    </form>
</body>
</html>
