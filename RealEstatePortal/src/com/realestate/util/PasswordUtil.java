package com.realestate.util;

import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.security.SecureRandom;
import java.util.Base64;

/**
 * PasswordUtil.java
 * Replaces PHP's password_hash() / password_verify().
 * Uses SHA-256 with a random salt (stored as "salt:hash").
 */
public class PasswordUtil {

    private PasswordUtil() {}

    /**
     * Hashes a plain-text password.
     * @return "salt:hash" string to store in the database
     */
    public static String hashPassword(String plainPassword) {
        try {
            SecureRandom random = new SecureRandom();
            byte[] saltBytes = new byte[16];
            random.nextBytes(saltBytes);
            String salt = Base64.getEncoder().encodeToString(saltBytes);

            MessageDigest md = MessageDigest.getInstance("SHA-256");
            md.update((salt + plainPassword).getBytes());
            String hash = Base64.getEncoder().encodeToString(md.digest());

            return salt + ":" + hash;
        } catch (NoSuchAlgorithmException e) {
            throw new RuntimeException("SHA-256 algorithm not available", e);
        }
    }

    /**
     * Verifies a plain-text password against a stored "salt:hash".
     * @return true if the password matches
     */
    public static boolean verifyPassword(String plainPassword, String storedValue) {
        if (storedValue == null || !storedValue.contains(":")) return false;
        try {
            String[] parts = storedValue.split(":", 2);
            String salt = parts[0];
            String storedHash = parts[1];

            MessageDigest md = MessageDigest.getInstance("SHA-256");
            md.update((salt + plainPassword).getBytes());
            String computedHash = Base64.getEncoder().encodeToString(md.digest());

            return computedHash.equals(storedHash);
        } catch (NoSuchAlgorithmException e) {
            throw new RuntimeException("SHA-256 algorithm not available", e);
        }
    }
}
