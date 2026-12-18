package com.codtech.controller;

import java.io.IOException;
import java.util.List;

import com.codtech.dao.ContactDAO;
import com.codtech.model.Contact;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/ViewContactsServlet")
public class ViewContactsServlet extends HttpServlet {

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

        List<Contact> contacts =
                contactDAO.getContactsByUserId(userId);

        request.setAttribute("contacts", contacts);

        request.getRequestDispatcher("contacts.jsp")
               .forward(request, response);
    }
}