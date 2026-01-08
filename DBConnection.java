package com.student.controller;

import java.sql.Connection;
import java.sql.DriverManager;

public class DBConnection {
    
    public static Connection getConnection() {
        try {
           
            Class.forName("com.mysql.cj.jdbc.Driver");
            
           
            String url = "jdbc:mysql://localhost:3306/studentDB";
            String username = "root";
            String password = "jhfhdil2374";  
            
           
            Connection conn = DriverManager.getConnection(url, username, password);
            System.out.println("✅ Database connected!");
            return conn;
            
        } catch (Exception e) {
            System.out.println("❌ Database connection failed!");
            System.out.println("Error: " + e.getMessage());
            e.printStackTrace();
            return null;
        }
    }
}