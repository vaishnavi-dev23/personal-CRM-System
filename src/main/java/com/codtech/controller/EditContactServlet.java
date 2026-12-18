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

@WebServlet("/EditContactServlet")
public class EditContactServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private ContactDAO contactDAO = new ContactDAO();

    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("userId") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        int userId = (Integer) session.getAttribute("userId");
        int contactId = Integer.parseInt(request.getParameter("id"));

        Contact contact = contactDAO.getContactById(contactId, userId);

        if (contact == null) {
            response.sendRedirect("ViewContactsServlet");
            return;
        }

        request.setAttribute("contact", contact);

        request.getRequestDispatcher("editContact.jsp")
               .forward(request, response);
    }
}