package com.mycompany.quizmanagement;

import javax.swing.*;
import java.awt.event.*;

public class UserDashboard extends JFrame
        implements ActionListener {

    JButton startQuizBtn;
    JButton backButton;

    public UserDashboard() {

        setTitle("User Dashboard");

        setSize(400, 350);

        setLayout(null);

        setDefaultCloseOperation(JFrame.EXIT_ON_CLOSE);

        startQuizBtn =
                new JButton("Start Quiz");

        startQuizBtn.setBounds(100, 80,180,40);

        add(startQuizBtn);

        backButton =
                new JButton("Logout");

        backButton.setBounds( 100,150, 180,40);

        add(backButton);

         startQuizBtn.addActionListener(this);

        backButton.addActionListener(this);

        setVisible(true);
    }

    @Override
    public void actionPerformed(ActionEvent e) {

        if(e.getSource() == startQuizBtn) {

            new CategoryFrame();

            dispose();
        }

        if(e.getSource() == backButton) {

            new LoginFrame();

            dispose();
        }
    }
}