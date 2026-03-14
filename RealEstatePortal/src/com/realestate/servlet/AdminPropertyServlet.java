package com.realestate.servlet;

import com.realestate.model.Property;
import com.realestate.service.PropertyService;

import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.List;

/**
 * AdminPropertyServlet.java
 * Admin CRUD for properties — equivalent to admin-panel/properties.php.
 *
 * GET  /admin/properties            → list all
 * GET  /admin/properties?action=add → show add form
 * GET  /admin/properties?action=edit&id=X → show edit form
 * POST /admin/properties            → action=add|edit|delete
 */
public class AdminPropertyServlet extends HttpServlet {

    private final PropertyService propertyService = new PropertyService();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        if (!AdminDashboardServlet.isAdmin(req)) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }

        String action = req.getParameter("action");

        try {
            if ("add".equals(action)) {
                req.getRequestDispatcher("/WEB-INF/views/admin/property-form.jsp")
                   .forward(req, resp);

            } else if ("edit".equals(action)) {
                int id = Integer.parseInt(req.getParameter("id"));
                Property p = propertyService.getDetail(id);
                req.setAttribute("property", p);
                req.setAttribute("editMode", true);
                req.getRequestDispatcher("/WEB-INF/views/admin/property-form.jsp")
                   .forward(req, resp);

            } else {
                List<Property> properties = propertyService.getAllForAdmin();
                req.setAttribute("properties", properties);
                req.getRequestDispatcher("/WEB-INF/views/admin/properties.jsp")
                   .forward(req, resp);
            }
        } catch (Exception e) {
            req.setAttribute("error", e.getMessage());
            req.getRequestDispatcher("/WEB-INF/views/admin/properties.jsp")
               .forward(req, resp);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        if (!AdminDashboardServlet.isAdmin(req)) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }

        String action = req.getParameter("action");

        try {
            if ("delete".equals(action)) {
                int id = Integer.parseInt(req.getParameter("id"));
                propertyService.deleteProperty(id);
                resp.sendRedirect(req.getContextPath() + "/admin/properties?deleted=1");
                return;
            }

            // Build property from form
            Property p = buildFromRequest(req);

            if ("edit".equals(action)) {
                p.setId(Integer.parseInt(req.getParameter("id")));
                propertyService.updateProperty(p);
                resp.sendRedirect(req.getContextPath() + "/admin/properties?updated=1");
            } else {
                // add
                HttpSession session = req.getSession(false);
                com.realestate.model.User admin =
                    (com.realestate.model.User) session.getAttribute("loggedInUser");
                p.setAgentId(admin.getId());
                propertyService.addProperty(p);
                resp.sendRedirect(req.getContextPath() + "/admin/properties?added=1");
            }

        } catch (IllegalArgumentException e) {
            req.setAttribute("error", e.getMessage());
            req.getRequestDispatcher("/WEB-INF/views/admin/property-form.jsp")
               .forward(req, resp);
        } catch (Exception e) {
            req.setAttribute("error", "Server error: " + e.getMessage());
            req.getRequestDispatcher("/WEB-INF/views/admin/property-form.jsp")
               .forward(req, resp);
        }
    }

    private Property buildFromRequest(HttpServletRequest req) {
        Property p = new Property();
        p.setTitle(req.getParameter("title"));
        p.setDescription(req.getParameter("description"));
        p.setType(req.getParameter("type"));
        p.setCategory(req.getParameter("category"));
        p.setPrice(parseDouble(req.getParameter("price")));
        p.setLocation(req.getParameter("location"));
        p.setCity(req.getParameter("city"));
        p.setBedrooms(parseInt(req.getParameter("bedrooms")));
        p.setBathrooms(parseInt(req.getParameter("bathrooms")));
        p.setAreaSqft(parseDouble(req.getParameter("area_sqft")));
        p.setImageUrl(req.getParameter("image_url"));
        p.setStatus(req.getParameter("status") != null ?
                    req.getParameter("status") : "Available");
        return p;
    }

    private int    parseInt(String s)    { try { return Integer.parseInt(s); }    catch (Exception e) { return 0; } }
    private double parseDouble(String s) { try { return Double.parseDouble(s); }  catch (Exception e) { return 0.0; } }
}
