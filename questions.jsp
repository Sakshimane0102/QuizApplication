<%@ page import="com.quizapp.util.QuestionDAO, com.quizapp.util.Question, java.util.List" %>
<link rel="stylesheet" type="text/css" href="styles.css">
<html>
<head>
    <title>Quiz</title>
</head>
<body>
    <h1>Quiz Questions</h1>
    <form action="results.jsp" method="post">
        <%
            QuestionDAO questionDAO = new QuestionDAO();
            List<Question> questions = questionDAO.getQuestions();
            int questionNumber = 1;
            for (Question q : questions) {
        %>
            <p><b>Question <%= questionNumber++ %>: <%= q.getQuestionText() %></b></p>
            <input type="radio" name="q<%= q.getQuestion_Id() %>" value="A"> <%= q.getOptionA() %><br>
            <input type="radio" name="q<%= q.getQuestion_Id() %>" value="B"> <%= q.getOptionB() %><br>
            <input type="radio" name="q<%= q.getQuestion_Id() %>" value="C"> <%= q.getOptionC() %><br>
            <input type="radio" name="q<%= q.getQuestion_Id() %>" value="D"> <%= q.getOptionD() %><br>
            <br>
        <%
            }
        %>
        <%
            System.out.println("Questions fetched: " + questions.size());
        %>
        <%
    if (session == null || session.getAttribute("username") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<button type="submit">Finish Quiz</button>
        <input type="submit" value="Submit Quiz">
    </form>
</body>
</html>
