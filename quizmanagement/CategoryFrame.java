package com.mycompany.quizmanagement;

import javax.swing.*;
import java.awt.event.*;

public class CategoryFrame extends JFrame implements ActionListener {

    JComboBox categoryBox;

    JButton startButton;

    public static String selectedCategory;

    public CategoryFrame() {

        setTitle("Select Category");

        setSize(400,300);

        setLayout(null);

        setDefaultCloseOperation(JFrame.EXIT_ON_CLOSE);

        String categories[] = {
                "English",
                "Maths",
                "Computer"
        };

        categoryBox = new JComboBox(categories);

        categoryBox.setBounds(100,80,180,40);

        add(categoryBox);

        startButton = new JButton("Start Quiz");

        startButton.setBounds(100,150,180,40);

        add(startButton);

        startButton.addActionListener(this);

        setVisible(true);
    }

    @Override
    public void actionPerformed(ActionEvent e) {

        selectedCategory = categoryBox.getSelectedItem().toString();

        new QuizFrame();

        dispose();
    }
}