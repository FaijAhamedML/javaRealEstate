package com.realestate.servlet;

import com.realestate.model.Booking;
import com.realestate.service.BookingService;

import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.List;

/**
 * AdminBookingServlet.java
 * Admin view and management of bookings — equivalent to booking-table.php.
 *
 * GET  /admin/bookings              → list all bookings
 * POST /admin/bookings?action=status → update booking status
 * POST /admin/bookings?action=delete → delete booking
 */
public class AdminBookingServlet extends HttpServlet {

    private final BookingService bookingService = new BookingService();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        if (!AdminDashboardServlet.isAdmin(req)) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }

        try {
            List<Booking> bookings = bookingService.getAllBookings();
            req.setAttribute("bookings", bookings);

            // Flash messages from redirects
            if ("1".equals(req.getParameter("updated")))
                req.setAttribute("success", "Booking status updated.");
            if ("1".equals(req.getParameter("deleted")))
                req.setAttribute("success", "Booking deleted.");

            req.getRequestDispatcher("/WEB-INF/views/admin/bookings.jsp")
               .forward(req, resp);

        } catch (Exception e) {
            req.setAttribute("error", "Error loading bookings: " + e.getMessage());
            req.getRequestDispatcher("/WEB-INF/views/admin/bookings.jsp")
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
            int id = Integer.parseInt(req.getParameter("id"));

            if ("delete".equals(action)) {
                bookingService.deleteBooking(id);
                resp.sendRedirect(req.getContextPath() + "/admin/bookings?deleted=1");

            } else if ("status".equals(action)) {
                String status = req.getParameter("status"); // Confirmed / Cancelled / Pending
                bookingService.updateStatus(id, status);
                resp.sendRedirect(req.getContextPath() + "/admin/bookings?updated=1");

            } else {
                resp.sendRedirect(req.getContextPath() + "/admin/bookings");
            }

        } catch (Exception e) {
            req.setAttribute("error", "Action failed: " + e.getMessage());
            doGet(req, resp);
        }
    }
}
