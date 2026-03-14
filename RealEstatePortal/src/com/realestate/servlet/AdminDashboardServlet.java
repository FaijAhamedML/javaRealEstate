package com.realestate.servlet;

import com.realestate.model.User;
import com.realestate.service.AuthService;
import com.realestate.service.BookingService;
import com.realestate.service.PropertyService;

import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;

/**
 * AdminDashboardServlet.java
 * Admin panel home — equivalent to admin-panel/index.php (dashboard).
 *
 * GET /admin/dashboard  → shows stats: total properties, bookings, users
 */
public class AdminDashboardServlet extends HttpServlet {

    private final PropertyService propertyService = new PropertyService();
    private final BookingService  bookingService  = new BookingService();
    private final AuthService     authService     = new AuthService();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        if (!isAdmin(req)) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }

        try {
            // Dashboard stat cards — equivalent to PHP COUNT(*) queries
            req.setAttribute("totalProperties",   propertyService.totalProperties());
            req.setAttribute("availableCount",     propertyService.availableCount());
            req.setAttribute("soldCount",          propertyService.soldCount());
            req.setAttribute("rentedCount",        propertyService.rentedCount());

            req.setAttribute("totalBookings",      bookingService.totalBookings());
            req.setAttribute("pendingBookings",    bookingService.pendingBookings());
            req.setAttribute("confirmedBookings",  bookingService.confirmedBookings());

            req.setAttribute("totalUsers",         authService.totalUsers());

            // Recent bookings for the dashboard table
            req.setAttribute("recentBookings",
                bookingService.getAllBookings().subList(
                    0, Math.min(5, bookingService.getAllBookings().size())));

            req.getRequestDispatcher("/WEB-INF/views/admin/dashboard.jsp")
               .forward(req, resp);

        } catch (Exception e) {
            req.setAttribute("error", "Dashboard error: " + e.getMessage());
            req.getRequestDispatcher("/WEB-INF/views/admin/dashboard.jsp")
               .forward(req, resp);
        }
    }

    static boolean isAdmin(HttpServletRequest req) {
        HttpSession session = req.getSession(false);
        if (session == null) return false;
        User user = (User) session.getAttribute("loggedInUser");
        return user != null && "admin".equals(user.getRole());
    }
}
