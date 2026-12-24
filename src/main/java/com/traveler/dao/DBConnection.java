package com.traveler.dao;

import java.sql.*;

public class DBConnection {
    public static Connection getConnection() {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");

            String host = System.getenv("MYSQLHOST");
            String port = System.getenv("MYSQLPORT");
            String db   = System.getenv("MYSQLDATABASE");
            String user = System.getenv("MYSQLUSER");
            String pass = System.getenv("MYSQLPASSWORD");

            String url;
            if (host != null) {
                url = "jdbc:mysql://" + host + ":" + port + "/" + db
                    + "?useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=UTC";
            } else {
                url = "jdbc:mysql://localhost:3306/smart_city_traveler";
                user = "root";
                pass = "8340";
            }
            return DriverManager.getConnection(url, user, pass);
        } catch (Exception e) { e.printStackTrace(); }
        return null;
    }
}