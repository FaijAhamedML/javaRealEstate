package com.realestate.model;

public class Booking {
    private int id;
    private int propertyId;
    private int userId;
    private String bookingDate;   // date user wants to visit
    private String message;
    private String status;        // Pending, Confirmed, Cancelled
    private String createdAt;

    // For display joins
    private String propertyTitle;
    private String userName;
    private String userEmail;
    private String userPhone;

    public Booking() {}

    public Booking(int id, int propertyId, int userId, String bookingDate,
                   String message, String status, String createdAt) {
        this.id = id;
        this.propertyId = propertyId;
        this.userId = userId;
        this.bookingDate = bookingDate;
        this.message = message;
        this.status = status;
        this.createdAt = createdAt;
    }

    // Getters & Setters
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public int getPropertyId() { return propertyId; }
    public void setPropertyId(int propertyId) { this.propertyId = propertyId; }

    public int getUserId() { return userId; }
    public void setUserId(int userId) { this.userId = userId; }

    public String getBookingDate() { return bookingDate; }
    public void setBookingDate(String bookingDate) { this.bookingDate = bookingDate; }

    public String getMessage() { return message; }
    public void setMessage(String message) { this.message = message; }

    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }

    public String getCreatedAt() { return createdAt; }
    public void setCreatedAt(String createdAt) { this.createdAt = createdAt; }

    public String getPropertyTitle() { return propertyTitle; }
    public void setPropertyTitle(String propertyTitle) { this.propertyTitle = propertyTitle; }

    public String getUserName() { return userName; }
    public void setUserName(String userName) { this.userName = userName; }

    public String getUserEmail() { return userEmail; }
    public void setUserEmail(String userEmail) { this.userEmail = userEmail; }

    public String getUserPhone() { return userPhone; }
    public void setUserPhone(String userPhone) { this.userPhone = userPhone; }

    @Override
    public String toString() {
        return "Booking{id=" + id + ", propertyId=" + propertyId +
               ", userId=" + userId + ", bookingDate='" + bookingDate +
               "', status='" + status + "'}";
    }
}
