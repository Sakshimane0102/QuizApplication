<link rel="stylesheet" type="text/css" href="styles.css">
<%@ page import="java.sql.Connection, java.sql.PreparedStatement, java.sql.SQLException" %>
<%@ page import="java.util.List, java.util.Map, java.util.HashMap" %>
<%@ page import="com.quizapp.util.DatabaseConnection, com.quizapp.util.QuestionDAO, com.quizapp.util.Question" %>
<html>
<head>
    <title>Quiz Results</title>
</head>
<body>
    <h1>Quiz Results</h1>

    <%
        QuestionDAO questionDAO = new QuestionDAO();
        List<Question> questions = questionDAO.getQuestions();
        Map<Integer, String> userAnswers = new HashMap<>();
        int score = 0;

        for (Question question : questions) {
            String userAnswer = request.getParameter("q" + question.getQuestion_Id());
            if (userAnswer != null) {
                userAnswers.put(question.getQuestion_Id(), userAnswer);

                // Check if the user's answer is correct
                if (userAnswer.equalsIgnoreCase(String.valueOf(question.getCorrectOption()))) {
                    score++;
                }
            }
        }

        // Save the user's score to the database
        String username = "Anonymous"; // Replace with logged-in username if you implement login
        try (Connection connection = DatabaseConnection.getConnection()) {
            String sql = "INSERT INTO Results (user_id, score) VALUES ((SELECT user_id FROM Users WHERE username = ?), ?)";
            PreparedStatement statement = connection.prepareStatement(sql);
            statement.setString(1, username);
            statement.setInt(2, score);
            int rows = statement.executeUpdate();

            if (rows > 0) {
                out.println("<p>Your score has been saved!</p>");
            } else {
                out.println("<p>Failed to save your score.</p>");
            }
        } catch (SQLException e) {
            e.printStackTrace();
            out.println("<p>Error saving score: " + e.getMessage() + "</p>");
        }

        // Display results to the user
        out.println("<p>Your score: " + score + " out of " + questions.size() + "</p>");
        out.println("<h3>Review Your Answers:</h3>");
        for (Question question : questions) {
            out.println("<p><b>Question:</b> " + question.getQuestionText() + "</p>");
            out.println("<p><b>Your Answer:</b> " + (userAnswers.get(question.getQuestion_Id()) != null ? userAnswers.get(question.getQuestion_Id()) : "No Answer") + "</p>");
            out.println("<p><b>Correct Answer:</b> " + question.getCorrectOption() + "</p>");
            out.println("<hr>");
        }
    %>
    <%
    if (session == null || session.getAttribute("username") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
    <form action="questions.jsp" method="get">
        <button type="submit">Retake Quiz</button>
    </form>

    <form action="leaderboard.jsp" method="get">
        <button type="submit">View Leaderboard</button>
    </form>
</body>
</html>
