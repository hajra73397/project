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
import java.awt.event.*;

public class LoginFrame extends JFrame implements ActionListener {

    JLabel l1, l2;
    JTextField tf1;
    JPasswordField pf;
    JButton loginBtn;

    public LoginFrame() {

        setTitle("Quiz App Login");
        setSize(400,300);
        setLayout(null); 

        l1 = new JLabel("Username:");
        l1.setBounds(50,50,100,30);
        add(l1);

        tf1 = new JTextField();
        tf1.setBounds(150,50,150,30);
        add(tf1);

        l2 = new JLabel("Password:");
        l2.setBounds(50,100,100,30);
        add(l2);

        pf = new JPasswordField();
        pf.setBounds(150,100,150,30);
        add(pf);

        loginBtn = new JButton("Login");
        loginBtn.setBounds(150,160,100,30);
        add(loginBtn);

        loginBtn.addActionListener(this);

        setVisible(true);
        setDefaultCloseOperation(JFrame.EXIT_ON_CLOSE);
    }

    public void actionPerformed(ActionEvent e) {

        String user = tf1.getText();
        String pass = pf.getText();

        if(user.equals("admin") && pass.equals("123")) {

            AdminDashboard ad = new AdminDashboard();

        } else {

            UserDashboard ud = new UserDashboard();
        }
    }
}