package com.realestate.servlet;

import com.realestate.model.Property;
import com.realestate.model.User;
import com.realestate.service.BookingService;
import com.realestate.service.PropertyService;

import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;

/**
 * BookingServlet.java
 * Handles property viewing/booking requests — equivalent to booking.php.
 *
 * GET  /booking?propertyId=X  → show booking form for a property
 * POST /booking               → submit booking request
 */
public class BookingServlet extends HttpServlet {

    private final BookingService  bookingService  = new BookingService();
    private final PropertyService propertyService = new PropertyService();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        // Must be logged in
        User loggedIn = getLoggedInUser(req);
        if (loggedIn == null) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }

        try {
            int propertyId = Integer.parseInt(req.getParameter("propertyId"));
            Property property = propertyService.getDetail(propertyId);

            if (property == null) {
                resp.sendError(HttpServletResponse.SC_NOT_FOUND, "Property not found.");
                return;
            }

            req.setAttribute("property", property);
            req.setAttribute("loggedInUser", loggedIn);
            req.getRequestDispatcher("/WEB-INF/views/booking.jsp").forward(req, resp);

        } catch (NumberFormatException e) {
            resp.sendError(HttpServletResponse.SC_BAD_REQUEST, "Invalid property ID.");
        } catch (Exception e) {
            req.setAttribute("error", "Error loading booking form: " + e.getMessage());
            req.getRequestDispatcher("/WEB-INF/views/booking.jsp").forward(req, resp);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        User loggedIn = getLoggedInUser(req);
        if (loggedIn == null) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }

        String propertyIdStr = req.getParameter("property_id");
        String bookingDate   = req.getParameter("booking_date");
        String message       = req.getParameter("message");

        try {
            int propertyId = Integer.parseInt(propertyIdStr);
            int bookingId  = bookingService.submitBooking(
                propertyId, loggedIn.getId(), bookingDate, message);

            if (bookingId > 0) {
                req.setAttribute("success",
                    "Your viewing request has been submitted! We will confirm shortly.");
            } else {
                req.setAttribute("error", "Booking could not be saved. Please try again.");
            }

            Property property = propertyService.getDetail(propertyId);
            req.setAttribute("property", property);
            req.setAttribute("loggedInUser", loggedIn);
            req.getRequestDispatcher("/WEB-INF/views/booking.jsp").forward(req, resp);

        } catch (IllegalArgumentException e) {
            req.setAttribute("error", e.getMessage());
            req.getRequestDispatcher("/WEB-INF/views/booking.jsp").forward(req, resp);
        } catch (Exception e) {
            req.setAttribute("error", "Booking error: " + e.getMessage());
            req.getRequestDispatcher("/WEB-INF/views/booking.jsp").forward(req, resp);
        }
    }

    private User getLoggedInUser(HttpServletRequest req) {
        HttpSession session = req.getSession(false);
        if (session == null) return null;
        return (User) session.getAttribute("loggedInUser");
    }
}
