package com.realestate.dao;

import com.realestate.model.Booking;
import com.realestate.util.DBConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

/**
 * BookingDAO.java
 * Handles all DB operations for Property Bookings / Viewing Requests.
 * Equivalent to booking.php and booking-table.php in the original PHP project.
 */
public class BookingDAO {

    // ── CREATE ────────────────────────────────────────────────────────────────

    /** Submit a new booking request. Returns generated ID. */
    public int createBooking(Booking b) throws SQLException {
        String sql = "INSERT INTO bookings (property_id, user_id, booking_date, message, status, created_at) " +
                     "VALUES (?,?,?,?,'Pending',NOW())";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            ps.setInt(1, b.getPropertyId());
            ps.setInt(2, b.getUserId());
            ps.setString(3, b.getBookingDate());
            ps.setString(4, b.getMessage());
            ps.executeUpdate();
            try (ResultSet keys = ps.getGeneratedKeys()) {
                if (keys.next()) return keys.getInt(1);
            }
        }
        return -1;
    }

    // ── READ ──────────────────────────────────────────────────────────────────

    /** All bookings with property title and user info joined (admin view). */
    public List<Booking> getAllBookings() throws SQLException {
        List<Booking> list = new ArrayList<>();
        String sql =
            "SELECT b.*, p.title AS property_title, " +
            "       u.full_name AS user_name, u.email AS user_email, u.phone AS user_phone " +
            "FROM bookings b " +
            "JOIN properties p ON b.property_id = p.id " +
            "JOIN users u ON b.user_id = u.id " +
            "ORDER BY b.created_at DESC";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) list.add(mapRow(rs, true));
        }
        return list;
    }

    /** Bookings made by a specific user (user dashboard). */
    public List<Booking> getBookingsByUser(int userId) throws SQLException {
        List<Booking> list = new ArrayList<>();
        String sql =
            "SELECT b.*, p.title AS property_title " +
            "FROM bookings b " +
            "JOIN properties p ON b.property_id = p.id " +
            "WHERE b.user_id = ? " +
            "ORDER BY b.created_at DESC";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, userId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) list.add(mapRow(rs, false));
            }
        }
        return list;
    }

    /** Bookings for a specific property (admin / agent view). */
    public List<Booking> getBookingsByProperty(int propertyId) throws SQLException {
        List<Booking> list = new ArrayList<>();
        String sql =
            "SELECT b.*, u.full_name AS user_name, u.email AS user_email, u.phone AS user_phone " +
            "FROM bookings b " +
            "JOIN users u ON b.user_id = u.id " +
            "WHERE b.property_id = ? " +
            "ORDER BY b.created_at DESC";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, propertyId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) list.add(mapRow(rs, true));
            }
        }
        return list;
    }

    public Booking getBookingById(int id) throws SQLException {
        String sql = "SELECT b.*, p.title AS property_title, " +
                     "u.full_name AS user_name, u.email AS user_email, u.phone AS user_phone " +
                     "FROM bookings b " +
                     "JOIN properties p ON b.property_id = p.id " +
                     "JOIN users u ON b.user_id = u.id " +
                     "WHERE b.id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) return mapRow(rs, true);
            }
        }
        return null;
    }

    // ── UPDATE ────────────────────────────────────────────────────────────────

    /** Update booking status: Pending → Confirmed / Cancelled. */
    public boolean updateStatus(int bookingId, String status) throws SQLException {
        String sql = "UPDATE bookings SET status = ? WHERE id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, status);
            ps.setInt(2, bookingId);
            return ps.executeUpdate() > 0;
        }
    }

    // ── DELETE ────────────────────────────────────────────────────────────────

    public boolean deleteBooking(int id) throws SQLException {
        String sql = "DELETE FROM bookings WHERE id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            return ps.executeUpdate() > 0;
        }
    }

    // ── STATS ─────────────────────────────────────────────────────────────────

    public int countAll() throws SQLException {
        String sql = "SELECT COUNT(*) FROM bookings";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            return rs.next() ? rs.getInt(1) : 0;
        }
    }

    public int countByStatus(String status) throws SQLException {
        String sql = "SELECT COUNT(*) FROM bookings WHERE status = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, status);
            try (ResultSet rs = ps.executeQuery()) {
                return rs.next() ? rs.getInt(1) : 0;
            }
        }
    }

    // ── HELPER ────────────────────────────────────────────────────────────────

    private Booking mapRow(ResultSet rs, boolean withJoins) throws SQLException {
        Booking b = new Booking();
        b.setId(rs.getInt("id"));
        b.setPropertyId(rs.getInt("property_id"));
        b.setUserId(rs.getInt("user_id"));
        b.setBookingDate(rs.getString("booking_date"));
        b.setMessage(rs.getString("message"));
        b.setStatus(rs.getString("status"));
        b.setCreatedAt(rs.getString("created_at"));
        if (withJoins) {
            trySet(b, rs, "property_title", "user_name", "user_email", "user_phone");
        } else {
            try { b.setPropertyTitle(rs.getString("property_title")); } catch (SQLException ignored) {}
        }
        return b;
    }

    private void trySet(Booking b, ResultSet rs, String... cols) {
        for (String col : cols) {
            try {
                switch (col) {
                    case "property_title": b.setPropertyTitle(rs.getString(col)); break;
                    case "user_name":      b.setUserName(rs.getString(col));      break;
                    case "user_email":     b.setUserEmail(rs.getString(col));     break;
                    case "user_phone":     b.setUserPhone(rs.getString(col));     break;
                }
            } catch (SQLException ignored) {}
        }
    }
}
