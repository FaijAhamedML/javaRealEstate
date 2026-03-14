package com.realestate.dao;

import com.realestate.model.Property;
import com.realestate.util.DBConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

/**
 * PropertyDAO.java
 * Handles all DB operations for Property listings.
 * Equivalent to the property fetch logic spread across index.php,
 * service.php, and admin-panel in the original PHP project.
 */
public class PropertyDAO {

    // ── READ ─────────────────────────────────────────────────────────────────

    /** Fetch all properties (admin view). */
    public List<Property> getAllProperties() throws SQLException {
        List<Property> list = new ArrayList<>();
        String sql = "SELECT * FROM properties ORDER BY created_at DESC";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) list.add(mapRow(rs));
        }
        return list;
    }

    /** Fetch only available properties for the public listing page. */
    public List<Property> getAvailableProperties() throws SQLException {
        List<Property> list = new ArrayList<>();
        String sql = "SELECT * FROM properties WHERE status = 'Available' ORDER BY created_at DESC";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) list.add(mapRow(rs));
        }
        return list;
    }

    /** Fetch a single property by ID. */
    public Property getPropertyById(int id) throws SQLException {
        String sql = "SELECT * FROM properties WHERE id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) return mapRow(rs);
            }
        }
        return null;
    }

    /** Search / filter properties by keyword, type, city, category. */
    public List<Property> searchProperties(String keyword, String type,
                                           String city, String category)
            throws SQLException {
        List<Property> list = new ArrayList<>();
        StringBuilder sql = new StringBuilder(
            "SELECT * FROM properties WHERE status = 'Available'");

        if (keyword != null && !keyword.isBlank())
            sql.append(" AND (title LIKE ? OR description LIKE ? OR location LIKE ?)");
        if (type != null && !type.isBlank())
            sql.append(" AND type = ?");
        if (city != null && !city.isBlank())
            sql.append(" AND city = ?");
        if (category != null && !category.isBlank())
            sql.append(" AND category = ?");
        sql.append(" ORDER BY created_at DESC");

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql.toString())) {
            int idx = 1;
            if (keyword != null && !keyword.isBlank()) {
                String like = "%" + keyword + "%";
                ps.setString(idx++, like);
                ps.setString(idx++, like);
                ps.setString(idx++, like);
            }
            if (type     != null && !type.isBlank())     ps.setString(idx++, type);
            if (city     != null && !city.isBlank())     ps.setString(idx++, city);
            if (category != null && !category.isBlank()) ps.setString(idx++, category);

            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) list.add(mapRow(rs));
            }
        }
        return list;
    }

    /** Fetch featured / latest N properties for the homepage. */
    public List<Property> getFeaturedProperties(int limit) throws SQLException {
        List<Property> list = new ArrayList<>();
        String sql = "SELECT * FROM properties WHERE status = 'Available' " +
                     "ORDER BY created_at DESC LIMIT ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, limit);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) list.add(mapRow(rs));
            }
        }
        return list;
    }

    // ── CREATE ────────────────────────────────────────────────────────────────

    /** Insert a new property listing. Returns generated ID. */
    public int addProperty(Property p) throws SQLException {
        String sql = "INSERT INTO properties " +
            "(title, description, type, category, price, location, city, " +
            " bedrooms, bathrooms, area_sqft, image_url, status, agent_id, created_at) " +
            "VALUES (?,?,?,?,?,?,?,?,?,?,?,?,?,NOW())";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            ps.setString(1, p.getTitle());
            ps.setString(2, p.getDescription());
            ps.setString(3, p.getType());
            ps.setString(4, p.getCategory());
            ps.setDouble(5, p.getPrice());
            ps.setString(6, p.getLocation());
            ps.setString(7, p.getCity());
            ps.setInt(8, p.getBedrooms());
            ps.setInt(9, p.getBathrooms());
            ps.setDouble(10, p.getAreaSqft());
            ps.setString(11, p.getImageUrl());
            ps.setString(12, p.getStatus());
            ps.setInt(13, p.getAgentId());
            ps.executeUpdate();
            try (ResultSet keys = ps.getGeneratedKeys()) {
                if (keys.next()) return keys.getInt(1);
            }
        }
        return -1;
    }

    // ── UPDATE ────────────────────────────────────────────────────────────────

    /** Update an existing property. */
    public boolean updateProperty(Property p) throws SQLException {
        String sql = "UPDATE properties SET title=?, description=?, type=?, category=?, " +
                     "price=?, location=?, city=?, bedrooms=?, bathrooms=?, " +
                     "area_sqft=?, image_url=?, status=? WHERE id=?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1,  p.getTitle());
            ps.setString(2,  p.getDescription());
            ps.setString(3,  p.getType());
            ps.setString(4,  p.getCategory());
            ps.setDouble(5,  p.getPrice());
            ps.setString(6,  p.getLocation());
            ps.setString(7,  p.getCity());
            ps.setInt(8,     p.getBedrooms());
            ps.setInt(9,     p.getBathrooms());
            ps.setDouble(10, p.getAreaSqft());
            ps.setString(11, p.getImageUrl());
            ps.setString(12, p.getStatus());
            ps.setInt(13,    p.getId());
            return ps.executeUpdate() > 0;
        }
    }

    // ── DELETE ────────────────────────────────────────────────────────────────

    /** Delete a property by ID. */
    public boolean deleteProperty(int id) throws SQLException {
        String sql = "DELETE FROM properties WHERE id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            return ps.executeUpdate() > 0;
        }
    }

    // ── STATS ─────────────────────────────────────────────────────────────────

    /** Count total properties (for admin dashboard). */
    public int countAll() throws SQLException {
        String sql = "SELECT COUNT(*) FROM properties";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            return rs.next() ? rs.getInt(1) : 0;
        }
    }

    /** Count properties by status. */
    public int countByStatus(String status) throws SQLException {
        String sql = "SELECT COUNT(*) FROM properties WHERE status = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, status);
            try (ResultSet rs = ps.executeQuery()) {
                return rs.next() ? rs.getInt(1) : 0;
            }
        }
    }

    // ── HELPER ────────────────────────────────────────────────────────────────

    private Property mapRow(ResultSet rs) throws SQLException {
        Property p = new Property();
        p.setId(rs.getInt("id"));
        p.setTitle(rs.getString("title"));
        p.setDescription(rs.getString("description"));
        p.setType(rs.getString("type"));
        p.setCategory(rs.getString("category"));
        p.setPrice(rs.getDouble("price"));
        p.setLocation(rs.getString("location"));
        p.setCity(rs.getString("city"));
        p.setBedrooms(rs.getInt("bedrooms"));
        p.setBathrooms(rs.getInt("bathrooms"));
        p.setAreaSqft(rs.getDouble("area_sqft"));
        p.setImageUrl(rs.getString("image_url"));
        p.setStatus(rs.getString("status"));
        p.setAgentId(rs.getInt("agent_id"));
        p.setCreatedAt(rs.getString("created_at"));
        return p;
    }
}
