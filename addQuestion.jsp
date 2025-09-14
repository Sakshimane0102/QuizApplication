<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.sql.Connection, java.sql.PreparedStatement" %>
<%@ page import="com.quizapp.util.DatabaseConnection" %>
<!DOCTYPE html>
<html>
<head>
    <title>Add a Question</title>
    <link rel="stylesheet" type="text/css" href="styles.css">
</head>
<body>
    <h1>Add a New Question</h1>
    <form action="addQuestion.jsp" method="post">
        <label>Question:</label><br>
        <textarea name="question_text" rows="4" cols="50" required></textarea><br><br>
        
        <label>Option A:</label><br>
        <input type="text" name="option_a" required><br><br>

        <label>Option B:</label><br>
        <input type="text" name="option_b" required><br><br>

        <label>Option C:</label><br>
        <input type="text" name="option_c" required><br><br>

        <label>Option D:</label><br>
        <input type="text" name="option_d" required><br><br>

        <label>Correct Option (A/B/C/D):</label><br>
        <input type="text" name="correct_option" maxlength="1" required><br><br>

        <button type="submit">Add Question</button>
    </form>

    <%
        // Handle form submission
        if ("POST".equalsIgnoreCase(request.getMethod())) {
            String questionText = request.getParameter("question_text");
            String optionA = request.getParameter("option_a");
            String optionB = request.getParameter("option_b");
            String optionC = request.getParameter("option_c");
            String optionD = request.getParameter("option_d");
            String correctOption = request.getParameter("correct_option");

            try (Connection connection = DatabaseConnection.getConnection()) {
                String sql = "INSERT INTO Questions (question_text, option_a, option_b, option_c, option_d, correct_option) VALUES (?, ?, ?, ?, ?, ?)";
                PreparedStatement statement = connection.prepareStatement(sql);
                statement.setString(1, questionText);
                statement.setString(2, optionA);
                statement.setString(3, optionB);
                statement.setString(4, optionC);
                statement.setString(5, optionD);
                statement.setString(6, correctOption);

                int rows = statement.executeUpdate();
                if (rows > 0) {
                    out.println("<p>Question added successfully!</p>");
                } else {
                    out.println("<p>Failed to add question. Try again.</p>");
                }
            } catch (Exception e) {
                e.printStackTrace();
                out.println("<p>Error: " + e.getMessage() + "</p>");
            }
        }
    %>
</body>
</html>
