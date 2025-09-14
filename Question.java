package com.quizapp.util;

public class Question {
    private int question_id;
    private String question_text;
    private String option_a;
    private String option_b;
    private String option_c;
    private String option_d;
    private char correct_option;

    // Getters and Setters
    public int getQuestion_Id() {
        return question_id;
    }

    public void setQuestion_Id(int question_id) {
        this.question_id = question_id;
    }

    public String getQuestionText() {
        return question_text;
    }

    public void setQuestionText(String question_text) {
        this.question_text = question_text;
    }

    public String getOptionA() {
        return option_a;
    }

    public void setOptionA(String option_a) {
        this.option_a = option_a;
    }

    public String getOptionB() {
        return option_b;
    }

    public void setOptionB(String option_b) {
        this.option_b = option_b;
    }

    public String getOptionC() {
        return option_c;
    }

    public void setOptionC(String option_c) {
        this.option_c = option_c;
    }

    public String getOptionD() {
        return option_d;
    }

    public void setOptionD(String option_d) {
        this.option_d = option_d;
    }

    public char getCorrectOption() {
        return correct_option;
    }

    public void setCorrectOption(char correct_option) {
        this.correct_option = correct_option;
    }
}
