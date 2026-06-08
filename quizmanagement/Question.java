/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.mycompany.quizmanagement;

/**
 *
 * @author Hajra Ahmed
 */
public class Question {
    private String category;
    private String question;
    private String option1;
    private String option2;
    private String option3;
    private String option4;
    private int correctOption;
    
    public Question(String category,String question,String option1, String option2, String option3, String option4,int correctOption ){
        this.category = category;
        this.question=question;
        this.option1=option1;
        this.option2=option2;
        this.option3=option3;
        this.option4=option4;
        this.correctOption=correctOption;
    }
     public String getCategory() {
        return category;
    }
    public String getQuestion(){
        return question;
    }
    public String getOption1(){
        return option1;
    }
    public String getOption2(){
        return option2;
    }
    public String getOption3(){
        return option3;
    }
    public String getOption4(){
        return option4;
    }
    public int getCorrectOption(){
        return correctOption;
    }
}
