package com.mycompany.quizmanagement;

import javax.swing.*;
import java.awt.event.*;

public class DeleteQuestionFrame extends JFrame
        implements ActionListener {

    JLabel indexLabel;
    JLabel infoLabel;

    JTextField indexField;

    JButton loadButton;
    JButton deleteButton;
    JButton backButton;

    public DeleteQuestionFrame() {

        
        setTitle("Delete Question");

        setSize(500,400);

        setLayout(null);

        setDefaultCloseOperation(JFrame.EXIT_ON_CLOSE);

        indexLabel = new JLabel("Question Index:");

        indexLabel.setBounds(50,50,120,30);

        add(indexLabel);

        indexField =
                new JTextField();

        indexField.setBounds(180,50,180,30);

        add(indexField);

        infoLabel =
                new JLabel("");

        infoLabel.setBounds(50,110,380,30);

        add(infoLabel);

        loadButton =
                new JButton("Load Question");

        loadButton.setBounds(140,160,180,40);

        add(loadButton);

        deleteButton =
                new JButton("Delete");

        deleteButton.setBounds(140,220,180,40);

        add(deleteButton);

        backButton =
                new JButton("Back");

        backButton.setBounds(140,280,180,40);

        add(backButton);

        loadButton.addActionListener(this);

        deleteButton.addActionListener(this);

        backButton.addActionListener(this);

        setVisible(true);
    }

    @Override
    public void actionPerformed(ActionEvent e) {

        if(e.getSource() == loadButton) {

            try {

                int index = Integer.parseInt(indexField.getText());

                Question q = QuizManager.getQuestion(index);

                if(q != null) {

                    infoLabel.setText(
                            "Category: "
                            + q.getCategory()
                            + " | Question: "
                            + q.getQuestion()
                    );

                } else {

                    JOptionPane.showMessageDialog(
                            this,
                            "Question Not Found!"
                    );
                }

            } catch(Exception ex) {

                JOptionPane.showMessageDialog(
                        this,
                        "Invalid Index!"
                );
            }
        }

        if(e.getSource() == deleteButton) {

            try {

                int index =
                        Integer.parseInt(
                                indexField.getText()
                        );

                QuizManager.deleteQuestion(index);

                JOptionPane.showMessageDialog(
                        this,
                        "Question Deleted Successfully!"
                );

                indexField.setText("");

                infoLabel.setText("");

            } catch(Exception ex) {

                JOptionPane.showMessageDialog(
                        this,
                        "Invalid Index!"
                );
            }
        }

            if(e.getSource() == backButton) {

            new AdminDashboard();

            dispose();
        }
    }
}