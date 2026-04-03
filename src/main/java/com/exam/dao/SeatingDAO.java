package com.exam.dao;

import com.exam.model.Seating;
import com.exam.util.DBConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class SeatingDAO {

    public String allocateSeats(String examDate) throws SQLException {
        // Clear existing allocations for that date
        try (Connection conn = DBConnection.getConnection()) {
            PreparedStatement del = conn.prepareStatement("DELETE FROM seating WHERE exam_date=?");
            del.setString(1, examDate);
            del.executeUpdate();

            // Get all students
            List<Integer> studentIds = new ArrayList<>();
            ResultSet rs = conn.createStatement().executeQuery("SELECT id FROM students ORDER BY reg_no");
            while (rs.next()) studentIds.add(rs.getInt("id"));

            if (studentIds.isEmpty()) return "No students found. Please register students first.";

            // Get all halls with capacity
            List<int[]> halls = new ArrayList<>(); // [hallId, capacity]
            ResultSet hrs = conn.createStatement().executeQuery("SELECT id, capacity FROM halls");
            while (hrs.next()) halls.add(new int[]{hrs.getInt("id"), hrs.getInt("capacity")});

            int totalCapacity = halls.stream().mapToInt(h -> h[1]).sum();
            if (studentIds.size() > totalCapacity)
                return "Not enough hall capacity for all students!";

            // Allocate seats
            PreparedStatement ps = conn.prepareStatement(
                "INSERT INTO seating (student_id, hall_id, seat_number, exam_date) VALUES (?, ?, ?, ?)");

            int studentIndex = 0;
            outer:
            for (int[] hall : halls) {
                int hallId = hall[0];
                int capacity = hall[1];
                for (int seat = 1; seat <= capacity; seat++) {
                    if (studentIndex >= studentIds.size()) break outer;
                    ps.setInt(1, studentIds.get(studentIndex));
                    ps.setInt(2, hallId);
                    ps.setInt(3, seat);
                    ps.setString(4, examDate);
                    ps.executeUpdate();
                    studentIndex++;
                }
            }
            return "SUCCESS:" + studentIndex + " students allocated successfully!";
        }
    }

    public List<Seating> getSeatingByDate(String examDate) throws SQLException {
        List<Seating> list = new ArrayList<>();
        String sql = "SELECT se.id, se.seat_number, se.exam_date, " +
                     "st.reg_no, st.name, st.department, h.hall_name " +
                     "FROM seating se " +
                     "JOIN students st ON se.student_id = st.id " +
                     "JOIN halls h ON se.hall_id = h.id " +
                     "WHERE se.exam_date = ? ORDER BY h.hall_name, se.seat_number";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, examDate);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Seating s = new Seating();
                s.setId(rs.getInt("id"));
                s.setSeatNumber(rs.getInt("seat_number"));
                s.setExamDate(rs.getString("exam_date"));
                s.setRegNo(rs.getString("reg_no"));
                s.setStudentName(rs.getString("name"));
                s.setDepartment(rs.getString("department"));
                s.setHallName(rs.getString("hall_name"));
                list.add(s);
            }
        }
        return list;
    }

    public Seating getSeatingByRegNo(String regNo, String examDate) throws SQLException {
        String sql = "SELECT se.seat_number, se.exam_date, st.reg_no, st.name, st.department, h.hall_name " +
                     "FROM seating se JOIN students st ON se.student_id=st.id " +
                     "JOIN halls h ON se.hall_id=h.id " +
                     "WHERE st.reg_no=? AND se.exam_date=?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, regNo);
            ps.setString(2, examDate);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                Seating s = new Seating();
                s.setSeatNumber(rs.getInt("seat_number"));
                s.setExamDate(rs.getString("exam_date"));
                s.setRegNo(rs.getString("reg_no"));
                s.setStudentName(rs.getString("name"));
                s.setDepartment(rs.getString("department"));
                s.setHallName(rs.getString("hall_name"));
                return s;
            }
        }
        return null;
    }
}
