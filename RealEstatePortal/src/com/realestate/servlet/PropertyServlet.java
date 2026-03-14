package com.realestate.servlet;

import com.realestate.model.Property;
import com.realestate.service.PropertyService;

import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.List;

/**
 * PropertyServlet.java
 * Handles public property listing and search — equivalent to service.php.
 *
 * GET  /properties          → all available listings
 * GET  /properties?search   → filtered by keyword/type/city/category
 * GET  /properties/detail?id=X → single property detail
 */
public class PropertyServlet extends HttpServlet {

    private final PropertyService propertyService = new PropertyService();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String pathInfo = req.getPathInfo(); // e.g. "/detail"

        if (pathInfo != null && pathInfo.equals("/detail")) {
            showDetail(req, resp);
        } else {
            showListings(req, resp);
        }
    }

    // ── /properties ───────────────────────────────────────────────────────────

    private void showListings(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String keyword  = req.getParameter("keyword");
        String type     = req.getParameter("type");
        String city     = req.getParameter("city");
        String category = req.getParameter("category");

        try {
            List<Property> properties;
            boolean isSearch = (keyword != null || type != null ||
                                city   != null || category != null);

            if (isSearch) {
                properties = propertyService.search(keyword, type, city, category);
                req.setAttribute("isSearch", true);
            } else {
                properties = propertyService.getAllAvailable();
                req.setAttribute("isSearch", false);
            }

            // Pass search params back so form can stay populated
            req.setAttribute("properties", properties);
            req.setAttribute("keyword",  keyword);
            req.setAttribute("type",     type);
            req.setAttribute("city",     city);
            req.setAttribute("category", category);

            req.getRequestDispatcher("/WEB-INF/views/properties.jsp").forward(req, resp);

        } catch (Exception e) {
            req.setAttribute("error", "Error loading properties: " + e.getMessage());
            req.getRequestDispatcher("/WEB-INF/views/properties.jsp").forward(req, resp);
        }
    }

    // ── /properties/detail?id=X ───────────────────────────────────────────────

    private void showDetail(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        try {
            int id = Integer.parseInt(req.getParameter("id"));
            Property property = propertyService.getDetail(id);

            if (property == null) {
                resp.sendError(HttpServletResponse.SC_NOT_FOUND, "Property not found.");
                return;
            }

            req.setAttribute("property", property);
            req.getRequestDispatcher("/WEB-INF/views/property-detail.jsp").forward(req, resp);

        } catch (NumberFormatException e) {
            resp.sendError(HttpServletResponse.SC_BAD_REQUEST, "Invalid property ID.");
        } catch (Exception e) {
            req.setAttribute("error", "Error loading property: " + e.getMessage());
            req.getRequestDispatcher("/WEB-INF/views/property-detail.jsp").forward(req, resp);
        }
    }
}
