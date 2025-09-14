<%@ page import="java.sql.Connection, java.sql.PreparedStatement, java.sql.ResultSet" %>
<%@ page import="javax.servlet.http.HttpSession" %>
<%@ page import="com.quizapp.util.DatabaseConnection" %>
<link rel="stylesheet" type="text/css" href="styles.css">
<html>
<head>
    <title>Submit Answer</title>
</head>
<body>
    <%
        HttpSession userSession = request.getSession(false);
        if (session == null || session.getAttribute("username") == null) {
            response.sendRedirect("login.jsp");
        }

        int userId = (int) session.getAttribute("user_id");
        int questionId = Integer.parseInt(request.getParameter("question_id"));
        String selectedOption = request.getParameter("answer");

        try (Connection connection = DatabaseConnection.getConnection()) {
            // Fetch the correct answer
            String correctAnswerQuery = "SELECT correct_option FROM Questions WHERE question_id = ?";
            PreparedStatement correctAnswerStmt = connection.prepareStatement(correctAnswerQuery);
            correctAnswerStmt.setInt(1, questionId);
            ResultSet resultSet = correctAnswerStmt.executeQuery();

            if (resultSet.next()) {
                String correctOption = resultSet.getString("correct_option");
                boolean isCorrect = selectedOption.equals(correctOption);

                // Save the user's answer
                String insertQuery = "INSERT INTO UserAnswers (user_id, question_id, selected_option, is_correct) VALUES (?, ?, ?, ?)";
                PreparedStatement insertStmt = connection.prepareStatement(insertQuery);
                insertStmt.setInt(1, userId);
                insertStmt.setInt(2, questionId);
                insertStmt.setString(3, selectedOption);
                insertStmt.setBoolean(4, isCorrect);
                insertStmt.executeUpdate();

                out.println("<p>Answer submitted successfully!</p>");
                out.println("<p>Your answer was " + (isCorrect ? "correct" : "incorrect") + ".</p>");
                out.println("<a href='questions.jsp'>Back to Questions</a>");
            }
        } catch (Exception e) {
            e.printStackTrace();
            out.println("<p>Error: " + e.getMessage() + "</p>");
        }
    %>
</body>
</html>
