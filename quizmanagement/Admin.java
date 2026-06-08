/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.mycompany.quizmanagement;

/**
 *
 * @author Hajra Ahmed
 */
public class Admin extends Person {
    public Admin(String username,String password){
        super(username, password);
    }
    
    @Override
    public void login()
    {
        System.out.println("Admin Logged in");
    }
}
