
package com.codtech.controller;

import java.io.IOException;
import java.util.List;

import com.codtech.dao.ContactDAO;
import com.codtech.model.Contact;
import com.codtech.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/CategoriesServlet")
public class CategoriesServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private ContactDAO contactDAO = new ContactDAO();

    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("loggedInUser") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        User user = (User) session.getAttribute("loggedInUser");

        List<Contact> contacts =
                contactDAO.getContactsByUserId(user.getUserId());

        request.setAttribute("contacts", contacts);

        request.getRequestDispatcher("categories.jsp")
                .forward(request, response);
    }
}
