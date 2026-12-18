
package com.codtech.controller;

import java.io.IOException;

import com.codtech.dao.ReminderDAO;
import com.codtech.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/UpdateReminderServlet")
public class UpdateReminderServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private ReminderDAO reminderDAO = new ReminderDAO();

    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("loggedInUser") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        try {
            User user = (User) session.getAttribute("loggedInUser");

            int reminderId = Integer.parseInt(
                    request.getParameter("id"));

            boolean success = reminderDAO.updateReminderStatus(
                    reminderId, user.getUserId());

            if (success) {
                response.sendRedirect("ViewRemindersServlet?success=completed");
            } else {
                response.sendRedirect("ViewRemindersServlet?error=failed");
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("ViewRemindersServlet?error=invalid");
        }
    }
}
