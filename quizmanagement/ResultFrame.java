/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.mycompany.quizmanagement;

/**
 *
 * @author Hajra Ahmed
 */
import javax.swing.*;

public class ResultFrame extends JFrame {

    JLabel totalQuestionsLabel;
    JLabel correctAnswersLabel;
    JLabel finalScoreLabel;

    public ResultFrame(int totalQuestions, int correctAnswers) {

        
        int finalScore = correctAnswers;

        setTitle("Quiz Result");
        setSize(400, 300);
        setLayout(null);
        setDefaultCloseOperation(JFrame.EXIT_ON_CLOSE);

        
        JLabel heading = new JLabel("Quiz Result");
        heading.setBounds(150, 20, 150, 30);
        add(heading);

                totalQuestionsLabel =
                new JLabel("Total Questions: " + totalQuestions);

        totalQuestionsLabel.setBounds(100, 80, 200, 30);
        add(totalQuestionsLabel);

               correctAnswersLabel =
                new JLabel("Correct Answers: " + correctAnswers);

        correctAnswersLabel.setBounds(100, 120, 200, 30);
        add(correctAnswersLabel);

               finalScoreLabel =
                new JLabel("Final Score: " + finalScore);

        finalScoreLabel.setBounds(100, 160, 200, 30);
        add(finalScoreLabel);

        setVisible(true);
    }
}
