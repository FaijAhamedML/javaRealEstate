package com.realestate.service;

import com.realestate.dao.BookingDAO;
import com.realestate.model.Booking;

import java.sql.SQLException;
import java.util.List;

/**
 * BookingService.java
 * Business logic for property bookings — replaces booking.php
 * and booking-table.php in the original PHP project.
 */
public class BookingService {

    private final BookingDAO dao = new BookingDAO();

    /**
     * Submit a property viewing / booking request.
     * Equivalent to the POST handler in booking.php.
     * @return generated booking ID
     */
    public int submitBooking(int propertyId, int userId,
                             String bookingDate, String message) throws SQLException {
        if (bookingDate == null || bookingDate.isBlank())
            throw new IllegalArgumentException("Preferred visit date is required.");

        Booking b = new Booking();
        b.setPropertyId(propertyId);
        b.setUserId(userId);
        b.setBookingDate(bookingDate);
        b.setMessage(message != null ? message.trim() : "");

        return dao.createBooking(b);
    }

    /** All bookings — admin dashboard (equivalent to booking-table.php). */
    public List<Booking> getAllBookings() throws SQLException {
        return dao.getAllBookings();
    }

    /** Bookings for a logged-in user (user dashboard). */
    public List<Booking> getMyBookings(int userId) throws SQLException {
        return dao.getBookingsByUser(userId);
    }

    /** Bookings for a specific property (agent / admin). */
    public List<Booking> getBookingsForProperty(int propertyId) throws SQLException {
        return dao.getBookingsByProperty(propertyId);
    }

    /** Confirm or cancel a booking (admin action). */
    public boolean updateStatus(int bookingId, String status) throws SQLException {
        if (!status.equals("Confirmed") && !status.equals("Cancelled") && !status.equals("Pending"))
            throw new IllegalArgumentException("Invalid status value: " + status);
        return dao.updateStatus(bookingId, status);
    }

    public boolean deleteBooking(int id) throws SQLException {
        return dao.deleteBooking(id);
    }

    // ── STATS ─────────────────────────────────────────────────────────────────

    public int totalBookings()     throws SQLException { return dao.countAll(); }
    public int pendingBookings()   throws SQLException { return dao.countByStatus("Pending"); }
    public int confirmedBookings() throws SQLException { return dao.countByStatus("Confirmed"); }
}
