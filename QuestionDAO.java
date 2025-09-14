package com.quizapp.util;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

public class QuestionDAO {
	public List<Question> getQuestions() {
	    List<Question> questions = new ArrayList<>();
	    try (Connection connection = DatabaseConnection.getConnection()) {
	        if (connection == null) {
	            System.out.println("Connection is null. Database connection failed.");
	            return questions;
	        }
	        System.out.println("Connected to database.");

	        String sql = "SELECT * FROM Questions";
	        PreparedStatement statement = connection.prepareStatement(sql);
	        System.out.println("Executing query: " + sql);
	        ResultSet resultSet = statement.executeQuery();

	        while (resultSet.next()) {
	            System.out.println("Processing question: " + resultSet.getString("question_text"));
	            Question question = new Question();
	            question.setQuestion_Id(resultSet.getInt("question_id"));
	            question.setQuestionText(resultSet.getString("question_text"));
	            question.setOptionA(resultSet.getString("option_a"));
	            question.setOptionB(resultSet.getString("option_b"));
	            question.setOptionC(resultSet.getString("option_c"));
	            question.setOptionD(resultSet.getString("option_d"));
	            question.setCorrectOption(resultSet.getString("correct_option").charAt(0));
	            questions.add(question);
	        }

	        System.out.println("Total questions retrieved: " + questions.size());
	    } catch (Exception e) {
	        System.out.println("Error in fetching questions: " + e.getMessage());
	        e.printStackTrace();
	    }
	    return questions;
	}


}
