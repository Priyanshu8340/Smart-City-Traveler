package com.traveler.dao;
import java.sql.*;
public class DBConnection {
    public static Connection getConnection() {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            return DriverManager.getConnection("jdbc:mysql://localhost:3306/smart_city_traveler", "root", "8340");
        } catch (Exception e) { e.printStackTrace(); }
        return null;
    }
}