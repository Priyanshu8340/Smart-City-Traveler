package com.traveler.dao;
import java.sql.*;

public class UserDAO {
    // Register - String hi aayega, User object nahi
    public boolean register(String name, String email, String password, String phone) {
        try {
            Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement("INSERT INTO users(name,email,password,phone) VALUES(?,?,?,?)");
            ps.setString(1, name); ps.setString(2, email);
            ps.setString(3, password); ps.setString(4, phone);
            return ps.executeUpdate() > 0;
        } catch (Exception e) { e.printStackTrace(); }
        return false;
    }

    // Login - sahi hai to naam return karega, galat hai to null
    public String login(String email, String password) {
        try {
            Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement("SELECT name FROM users WHERE email=? AND password=?");
            ps.setString(1, email); ps.setString(2, password);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) return rs.getString("name");
        } catch (Exception e) { e.printStackTrace(); }
        return null;
    }

    // Update - String se hi update
    public boolean updateProfile(String name, String phone, String password, String email) {
        try {
            Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement("UPDATE users SET name=?, phone=?, password=? WHERE email=?");
            ps.setString(1, name); ps.setString(2, phone);
            ps.setString(3, password); ps.setString(4, email);
            return ps.executeUpdate() > 0;
        } catch (Exception e) { e.printStackTrace(); }
        return false;
    }
}