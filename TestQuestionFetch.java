package com.quizapp.util;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

public class TestQuestionFetch {
	public static void main(String[] args) {
	    try (Connection connection = DatabaseConnection.getConnection()) {
	        if (connection != null) {
	            System.out.println("Database connected successfully.");
	            String sql = "SELECT * FROM Questions";
	            PreparedStatement statement = connection.prepareStatement(sql);
	            ResultSet resultSet = statement.executeQuery();
	            
	            while (resultSet.next()) {
	                System.out.println("Question: " + resultSet.getString("question_text"));
	            }
	        } else {
	            System.out.println("Failed to connect to the database.");
	        }
	    } catch (Exception e) {
	        e.printStackTrace();
	    }
	}

}