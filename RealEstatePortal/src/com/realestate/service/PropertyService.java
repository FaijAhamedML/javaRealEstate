package com.realestate.service;

import com.realestate.dao.PropertyDAO;
import com.realestate.model.Property;

import java.sql.SQLException;
import java.util.List;

/**
 * PropertyService.java
 * Business logic layer for properties — sits between Servlets and the DAO.
 * Mirrors the validation and filtering logic that was inline in PHP pages.
 */
public class PropertyService {

    private final PropertyDAO dao = new PropertyDAO();

    // ── PUBLIC LISTING ────────────────────────────────────────────────────────

    public List<Property> getListingsForHomepage() throws SQLException {
        return dao.getFeaturedProperties(6);
    }

    public List<Property> getAllAvailable() throws SQLException {
        return dao.getAvailableProperties();
    }

    public List<Property> search(String keyword, String type, String city, String category)
            throws SQLException {
        // Sanitise inputs before passing to DAO
        keyword  = sanitise(keyword);
        type     = sanitise(type);
        city     = sanitise(city);
        category = sanitise(category);
        return dao.searchProperties(keyword, type, city, category);
    }

    public Property getDetail(int id) throws SQLException {
        return dao.getPropertyById(id);
    }

    // ── ADMIN / AGENT ─────────────────────────────────────────────────────────

    public List<Property> getAllForAdmin() throws SQLException {
        return dao.getAllProperties();
    }

    /**
     * Add a new property with basic validation.
     * @return generated ID, or throws IllegalArgumentException on bad input
     */
    public int addProperty(Property p) throws SQLException {
        validateProperty(p);
        return dao.addProperty(p);
    }

    public boolean updateProperty(Property p) throws SQLException {
        validateProperty(p);
        return dao.updateProperty(p);
    }

    public boolean deleteProperty(int id) throws SQLException {
        return dao.deleteProperty(id);
    }

    // ── DASHBOARD STATS ───────────────────────────────────────────────────────

    public int totalProperties()    throws SQLException { return dao.countAll(); }
    public int availableCount()     throws SQLException { return dao.countByStatus("Available"); }
    public int soldCount()          throws SQLException { return dao.countByStatus("Sold"); }
    public int rentedCount()        throws SQLException { return dao.countByStatus("Rented"); }

    // ── HELPERS ───────────────────────────────────────────────────────────────

    private void validateProperty(Property p) {
        if (p.getTitle() == null || p.getTitle().isBlank())
            throw new IllegalArgumentException("Property title is required.");
        if (p.getPrice() <= 0)
            throw new IllegalArgumentException("Price must be greater than zero.");
        if (p.getCity() == null || p.getCity().isBlank())
            throw new IllegalArgumentException("City is required.");
    }

    private String sanitise(String s) {
        return (s == null || s.isBlank()) ? null : s.trim();
    }
}
