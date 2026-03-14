package com.realestate.service;

import com.realestate.dao.UserDAO;
import com.realestate.model.User;

import java.sql.SQLException;
import java.util.regex.Pattern;

/**
 * AuthService.java
 * Business logic for authentication — replaces auth/login.php,
 * auth/register.php, and session checks spread across PHP pages.
 */
public class AuthService {

    private static final Pattern EMAIL_PATTERN =
        Pattern.compile("^[A-Za-z0-9+_.-]+@[A-Za-z0-9.-]+$");

    private final UserDAO dao = new UserDAO();

    /**
     * Login.
     * @return authenticated User, or null if credentials are wrong
     */
    public User login(String email, String password) throws SQLException {
        if (email == null || password == null) return null;
        return dao.login(email.trim().toLowerCase(), password);
    }

    /**
     * Register a new user account.
     * @return generated user ID
     * @throws IllegalArgumentException on validation failure
     * @throws SQLException if email already in use (returns -2 from DAO)
     */
    public int register(String fullName, String email, String password,
                        String confirmPassword, String phone) throws SQLException {

        // Validation
        if (fullName == null || fullName.isBlank())
            throw new IllegalArgumentException("Full name is required.");
        if (email == null || !EMAIL_PATTERN.matcher(email.trim()).matches())
            throw new IllegalArgumentException("A valid email address is required.");
        if (password == null || password.length() < 6)
            throw new IllegalArgumentException("Password must be at least 6 characters.");
        if (!password.equals(confirmPassword))
            throw new IllegalArgumentException("Passwords do not match.");

        User user = new User();
        user.setFullName(fullName.trim());
        user.setEmail(email.trim().toLowerCase());
        user.setPhone(phone != null ? phone.trim() : "");
        user.setRole("user");

        int result = dao.register(user, password);
        if (result == -2)
            throw new IllegalArgumentException("An account with that email already exists.");
        return result;
    }

    public User getUserById(int id) throws SQLException {
        return dao.getUserById(id);
    }

    public boolean changePassword(int userId, String oldPassword,
                                   String newPassword) throws SQLException {
        User user = dao.getUserById(userId);
        if (user == null) return false;

        // Re-verify old password
        User verified = dao.login(user.getEmail(), oldPassword);
        if (verified == null) return false;

        if (newPassword == null || newPassword.length() < 6)
            throw new IllegalArgumentException("New password must be at least 6 characters.");

        return dao.changePassword(userId, newPassword);
    }

    // ── ADMIN ─────────────────────────────────────────────────────────────────

    public java.util.List<User> getAllUsers() throws SQLException {
        return dao.getAllUsers();
    }

    public boolean deleteUser(int id) throws SQLException {
        return dao.deleteUser(id);
    }

    public int totalUsers() throws SQLException {
        return dao.countAll();
    }
}
