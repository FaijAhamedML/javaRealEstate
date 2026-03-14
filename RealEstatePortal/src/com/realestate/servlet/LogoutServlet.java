package com.realestate.servlet;

import javax.servlet.http.*;
import java.io.IOException;

/**
 * LogoutServlet.java
 * Destroys the session — equivalent to auth/logout.php.
 *
 * GET /logout → invalidate session → redirect to login
 */
public class LogoutServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws IOException {

        HttpSession session = req.getSession(false);
        if (session != null) {
            session.invalidate(); // Equivalent to PHP session_destroy()
        }
        resp.sendRedirect(req.getContextPath() + "/login");
    }
}
