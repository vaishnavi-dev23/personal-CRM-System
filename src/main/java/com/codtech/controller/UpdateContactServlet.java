package com.codtech.controller;

import java.io.IOException;

import com.codtech.dao.ContactDAO;
import com.codtech.model.Contact;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/UpdateContactServlet")
public class UpdateContactServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private ContactDAO contactDAO = new ContactDAO();

    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("userId") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        int userId = (Integer) session.getAttribute("userId");

        int contactId = Integer.parseInt(
                request.getParameter("contactId"));

        Contact contact = new Contact();

        contact.setContactId(contactId);
        contact.setUserId(userId);
        contact.setFullName(request.getParameter("fullName"));
        contact.setEmail(request.getParameter("email"));
        contact.setPhone(request.getParameter("phone"));
        contact.setCompany(request.getParameter("company"));
        contact.setCategory(request.getParameter("category"));
        contact.setAddress(request.getParameter("address"));
        contact.setNotes(request.getParameter("notes"));

        boolean updated = contactDAO.updateContact(contact);

        if (updated) {
            response.sendRedirect("ViewContactsServlet?success=updated");
        } else {
            response.sendRedirect("ViewContactsServlet?error=update");
        }
    }
}