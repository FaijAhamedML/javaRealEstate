package com.realestate.servlet;

import com.realestate.model.User;
import com.realestate.service.AuthService;

import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;

/**
 * LoginServlet.java
 * Handles user login — equivalent to auth/login.php.
 *
 * GET  /login  → show login form
 * POST /login  → process credentials, set session, redirect
 */
public class LoginServlet extends HttpServlet {

    private final AuthService authService = new AuthService();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        // Already logged in? Redirect away
        HttpSession session = req.getSession(false);
        if (session != null && session.getAttribute("loggedInUser") != null) {
            redirectByRole((User) session.getAttribute("loggedInUser"), resp);
            return;
        }
        req.getRequestDispatcher("/WEB-INF/views/login.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String email    = req.getParameter("email");
        String password = req.getParameter("password");

        try {
            User user = authService.login(email, password);

            if (user == null) {
                req.setAttribute("error", "Invalid email or password. Please try again.");
                req.setAttribute("email", email);
                req.getRequestDispatcher("/WEB-INF/views/login.jsp").forward(req, resp);
                return;
            }

            // Create session — equivalent to PHP $_SESSION['user_id'] = $row['id']
            HttpSession session = req.getSession(true);
            session.setAttribute("loggedInUser", user);
            session.setAttribute("userId",       user.getId());
            session.setAttribute("userRole",     user.getRole());
            session.setMaxInactiveInterval(30 * 60); // 30 minutes

            redirectByRole(user, resp);

        } catch (Exception e) {
            req.setAttribute("error", "Login error: " + e.getMessage());
            req.getRequestDispatcher("/WEB-INF/views/login.jsp").forward(req, resp);
        }
    }

    private void redirectByRole(User user, HttpServletResponse resp) throws IOException {
        if ("admin".equals(user.getRole())) {
            resp.sendRedirect("admin/dashboard");
        } else {
            resp.sendRedirect("properties");
        }
    }
}
