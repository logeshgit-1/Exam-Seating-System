package com.exam.dao;

import com.exam.model.Hall;
import com.exam.util.DBConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class HallDAO {

    public List<Hall> getAllHalls() throws SQLException {
        List<Hall> list = new ArrayList<>();
        String sql = "SELECT * FROM halls";
        try (Connection conn = DBConnection.getConnection();
             Statement st = conn.createStatement();
             ResultSet rs = st.executeQuery(sql)) {
            while (rs.next()) {
                Hall h = new Hall();
                h.setId(rs.getInt("id"));
                h.setHallName(rs.getString("hall_name"));
                h.setCapacity(rs.getInt("capacity"));
                list.add(h);
            }
        }
        return list;
    }

    public boolean addHall(Hall hall) throws SQLException {
        String sql = "INSERT INTO halls (hall_name, capacity) VALUES (?, ?)";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, hall.getHallName());
            ps.setInt(2, hall.getCapacity());
            return ps.executeUpdate() > 0;
        }
    }
}
