package com.traveler.dao;
import java.sql.*;
public class BookingDAO {
    public int createBooking(String email, int travelId, String date, int seats, double total) {
        try {
            Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement("INSERT INTO bookings(user_email,travel_id,travel_date,seats_booked,total_price) VALUES(?,?,?,?,?)", Statement.RETURN_GENERATED_KEYS);
            ps.setString(1, email); ps.setInt(2, travelId); ps.setString(3, date); ps.setInt(4, seats); ps.setDouble(5, total);
            ps.executeUpdate();
            ResultSet rs = ps.getGeneratedKeys();
            if (rs.next()) return rs.getInt(1);
        } catch (Exception e) { e.printStackTrace(); }
        return -1;
    }
    public boolean savePayment(int bookingId, double amount, String method) {
        try {
            Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement("INSERT INTO payments(booking_id,amount,payment_method) VALUES(?,?,?)");
            ps.setInt(1, bookingId); ps.setDouble(2, amount); ps.setString(3, method);
            return ps.executeUpdate() > 0;
        } catch (Exception e) { e.printStackTrace(); }
        return false;
    }
}