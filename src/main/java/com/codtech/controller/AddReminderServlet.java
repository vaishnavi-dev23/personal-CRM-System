package com.codtech.controller;

import java.io.IOException;
import java.sql.Timestamp;

import com.codtech.dao.ContactDAO;
import com.codtech.dao.ReminderDAO;
import com.codtech.model.Contact;
import com.codtech.model.Reminder;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/AddReminderServlet")
public class AddReminderServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private ReminderDAO reminderDAO = new ReminderDAO();
    private ContactDAO contactDAO = new ContactDAO();

    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("loggedInUser") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        try {
            int contactId = Integer.parseInt(
                    request.getParameter("contactId"));

            int userId = ((com.codtech.model.User)
                    session.getAttribute("loggedInUser")).getUserId();

            Contact contact = contactDAO.getContactById(contactId, userId);

            if (contact == null) {
                response.sendRedirect("ViewContactsServlet");
                return;
            }

            String title = request.getParameter("reminderTitle");
            String date = request.getParameter("reminderDate");
            String description = request.getParameter("description");

            Reminder reminder = new Reminder();

            reminder.setContactId(contactId);
            reminder.setReminderTitle(title);
            reminder.setReminderDate(
                    Timestamp.valueOf(date.replace("T", " ") + ":00"));
            reminder.setDescription(description);

            boolean success = reminderDAO.addReminder(reminder);

            if (success) {
                response.sendRedirect("ViewRemindersServlet?success=added");
            } else {
                response.sendRedirect("ViewRemindersServlet?error=failed");
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("ViewContactsServlet?error=invalid");
        }
    }
}