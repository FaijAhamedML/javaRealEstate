package com.realestate.servlet;

import com.realestate.model.Property;
import com.realestate.service.PropertyService;

import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.List;

/**
 * IndexServlet.java
 * Handles the homepage — equivalent to index.php.
 * Loads featured/latest available properties for display.
 */
public class IndexServlet extends HttpServlet {

    private final PropertyService propertyService = new PropertyService();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        try {
            List<Property> featured = propertyService.getListingsForHomepage();
            req.setAttribute("featuredProperties", featured);
            req.setAttribute("totalAvailable", propertyService.availableCount());
            req.getRequestDispatcher("/WEB-INF/views/index.jsp").forward(req, resp);
        } catch (Exception e) {
            req.setAttribute("error", "Unable to load listings: " + e.getMessage());
            req.getRequestDispatcher("/WEB-INF/views/index.jsp").forward(req, resp);
        }
    }
}
