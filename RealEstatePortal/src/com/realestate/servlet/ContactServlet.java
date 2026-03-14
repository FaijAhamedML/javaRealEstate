package com.realestate.servlet;

import com.realestate.dao.ContactDAO;
import com.realestate.model.Contact;

import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;

/**
 * ContactServlet.java
 * Handles the public contact form — equivalent to contact.php.
 *
 * GET  /contact  → show contact page
 * POST /contact  → save message, show confirmation
 */
public class ContactServlet extends HttpServlet {

    private final ContactDAO contactDAO = new ContactDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        req.getRequestDispatcher("/WEB-INF/views/contact.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String name    = req.getParameter("name");
        String email   = req.getParameter("email");
        String phone   = req.getParameter("phone");
        String subject = req.getParameter("subject");
        String message = req.getParameter("message");

        // Basic validation
        if (name == null || name.isBlank() ||
            email == null || email.isBlank() ||
            message == null || message.isBlank()) {

            req.setAttribute("error", "Name, email, and message are required.");
            req.setAttribute("name",    name);
            req.setAttribute("email",   email);
            req.setAttribute("phone",   phone);
            req.setAttribute("subject", subject);
            req.setAttribute("message", message);
            req.getRequestDispatcher("/WEB-INF/views/contact.jsp").forward(req, resp);
            return;
        }

        try {
            Contact contact = new Contact();
            contact.setName(name.trim());
            contact.setEmail(email.trim());
            contact.setPhone(phone != null ? phone.trim() : "");
            contact.setSubject(subject != null ? subject.trim() : "General Enquiry");
            contact.setMessage(message.trim());

            contactDAO.saveContact(contact);

            req.setAttribute("success",
                "Thank you for contacting us! We will get back to you soon.");
            req.getRequestDispatcher("/WEB-INF/views/contact.jsp").forward(req, resp);

        } catch (Exception e) {
            req.setAttribute("error", "Could not send message: " + e.getMessage());
            req.getRequestDispatcher("/WEB-INF/views/contact.jsp").forward(req, resp);
        }
    }
}
