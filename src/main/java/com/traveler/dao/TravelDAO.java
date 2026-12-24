package com.traveler.dao;
import java.sql.*; import java.util.*;
public class TravelDAO {
    // Collection - List me result dega
    public List<String[]> search(String from, String to, String type) {
        List<String[]> list = new ArrayList<>();
        try {
            Connection con = DBConnection.getConnection();
            String sql = "SELECT * FROM travel_options WHERE from_city=? AND to_city=?";
            if (!type.equals("All")) sql += " AND travel_type=?";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, from); ps.setString(2, to);
            if (!type.equals("All")) ps.setString(3, type);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                String[] row = new String[7];
                row[0] = rs.getString("id"); row[1] = rs.getString("from_city");
                row[2] = rs.getString("to_city"); row[3] = rs.getString("travel_type");
                row[4] = rs.getString("departure_time"); row[5] = rs.getString("price");
                row[6] = rs.getString("seats");
                list.add(row);
            }
        } catch (Exception e) { e.printStackTrace(); }
        return list;
    }
}