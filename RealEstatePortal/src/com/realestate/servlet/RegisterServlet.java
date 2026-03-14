package com.realestate.servlet;

import com.realestate.service.AuthService;

import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;

/**
 * RegisterServlet.java
 * Handles user registration — equivalent to auth/register.php.
 *
 * GET  /register  → show registration form
 * POST /register  → validate, create account, redirect to login
 */
public class RegisterServlet extends HttpServlet {

    private final AuthService authService = new AuthService();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        req.getRequestDispatcher("/WEB-INF/views/register.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String fullName         = req.getParameter("full_name");
        String email            = req.getParameter("email");
        String password         = req.getParameter("password");
        String confirmPassword  = req.getParameter("confirm_password");
        String phone            = req.getParameter("phone");

        try {
            int newId = authService.register(fullName, email, password, confirmPassword, phone);

            if (newId > 0) {
                req.setAttribute("success",
                    "Account created successfully! You can now log in.");
                req.getRequestDispatcher("/WEB-INF/views/login.jsp").forward(req, resp);
            } else {
                req.setAttribute("error", "Registration failed. Please try again.");
                repopulate(req, fullName, email, phone);
                req.getRequestDispatcher("/WEB-INF/views/register.jsp").forward(req, resp);
            }

        } catch (IllegalArgumentException e) {
            req.setAttribute("error", e.getMessage());
            repopulate(req, fullName, email, phone);
            req.getRequestDispatcher("/WEB-INF/views/register.jsp").forward(req, resp);
        } catch (Exception e) {
            req.setAttribute("error", "Server error: " + e.getMessage());
            req.getRequestDispatcher("/WEB-INF/views/register.jsp").forward(req, resp);
        }
    }

    private void repopulate(HttpServletRequest req,
                             String fullName, String email, String phone) {
        req.setAttribute("fullName", fullName);
        req.setAttribute("email",    email);
        req.setAttribute("phone",    phone);
    }
}
