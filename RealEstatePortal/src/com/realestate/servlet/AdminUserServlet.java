package com.realestate.servlet;

import com.realestate.model.User;
import com.realestate.service.AuthService;

import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.List;

/**
 * AdminUserServlet.java
 * Admin management of registered users — equivalent to admin-panel/users.php.
 *
 * GET  /admin/users              → list all users
 * POST /admin/users?action=delete → delete a user
 * POST /admin/users?action=role   → change user role
 */
public class AdminUserServlet extends HttpServlet {

    private final AuthService authService = new AuthService();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        if (!AdminDashboardServlet.isAdmin(req)) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }

        try {
            List<User> users = authService.getAllUsers();
            req.setAttribute("users", users);

            if ("1".equals(req.getParameter("deleted")))
                req.setAttribute("success", "User deleted successfully.");
            if ("1".equals(req.getParameter("updated")))
                req.setAttribute("success", "User role updated.");

            req.getRequestDispatcher("/WEB-INF/views/admin/users.jsp").forward(req, resp);

        } catch (Exception e) {
            req.setAttribute("error", "Error loading users: " + e.getMessage());
            req.getRequestDispatcher("/WEB-INF/views/admin/users.jsp").forward(req, resp);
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
            int targetId = Integer.parseInt(req.getParameter("id"));

            // Prevent admin deleting own account
            HttpSession session = req.getSession(false);
            User adminUser = (User) session.getAttribute("loggedInUser");
            if (adminUser.getId() == targetId) {
                req.setAttribute("error", "You cannot modify your own account here.");
                doGet(req, resp);
                return;
            }

            if ("delete".equals(action)) {
                authService.deleteUser(targetId);
                resp.sendRedirect(req.getContextPath() + "/admin/users?deleted=1");

            } else if ("role".equals(action)) {
                String newRole = req.getParameter("role");
                User u = authService.getUserById(targetId);
                if (u != null) {
                    u.setRole(newRole);
                    // Use DAO directly via service for role update
                    new com.realestate.dao.UserDAO().updateUser(u);
                }
                resp.sendRedirect(req.getContextPath() + "/admin/users?updated=1");

            } else {
                resp.sendRedirect(req.getContextPath() + "/admin/users");
            }

        } catch (Exception e) {
            req.setAttribute("error", "Action failed: " + e.getMessage());
            doGet(req, resp);
        }
    }
}
