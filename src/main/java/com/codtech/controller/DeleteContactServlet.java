package com.codtech.controller;

import java.io.IOException;

import com.codtech.dao.ContactDAO;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/DeleteContactServlet")
public class DeleteContactServlet extends HttpServlet {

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

        boolean deleted = contactDAO.deleteContact(contactId, userId);

        if (deleted) {
            response.sendRedirect("ViewContactsServlet?success=deleted");
        } else {
            response.sendRedirect("ViewContactsServlet?error=delete");
        }
    }
}