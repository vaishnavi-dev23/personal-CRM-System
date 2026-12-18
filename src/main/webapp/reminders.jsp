<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="com.codtech.model.Reminder" %>
<%@ page import="com.codtech.model.Contact" %>
<%@ page import="java.text.SimpleDateFormat" %>

<%
    if (session.getAttribute("loggedInUser") == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    List<Reminder> reminders =
            (List<Reminder>) request.getAttribute("reminders");

    List<Contact> contacts =
            (List<Contact>) request.getAttribute("contacts");

    SimpleDateFormat dateFormat =
            new SimpleDateFormat("dd MMM yyyy, hh:mm a");
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>My Reminders - Personal CRM</title>

<style>
* {
    box-sizing: border-box;
}

body {
    margin: 0;
    padding: 35px;
    font-family: Arial, sans-serif;
    background: #f3f6fc;
    color: #26344a;
    font-size: 18px;
}

.container {
    max-width: 1100px;
    margin: auto;
}

h1 {
    font-size: 34px;
    color: #243b64;
}

.card {
    background: white;
    padding: 28px;
    border-radius: 12px;
    margin-bottom: 28px;
    box-shadow: 0 3px 12px rgba(0,0,0,0.07);
}

label {
    display: block;
    font-weight: bold;
    margin: 16px 0 8px;
    font-size: 18px;
}

input, select, textarea {
    width: 100%;
    padding: 13px;
    border: 1px solid #ccd5e2;
    border-radius: 7px;
    font-size: 17px;
}

textarea {
    min-height: 90px;
}

button {
    margin-top: 20px;
    padding: 13px 24px;
    background: #315da8;
    color: white;
    border: none;
    border-radius: 7px;
    font-size: 17px;
    cursor: pointer;
}

.reminder {
    border: 1px solid #dce3ef;
    padding: 20px;
    border-radius: 9px;
    margin-top: 18px;
    background: #fbfcff;
}

.reminder h3 {
    font-size: 22px;
    color: #315da8;
}

.status {
    display: inline-block;
    padding: 6px 12px;
    background: #fff0cc;
    color: #805800;
    border-radius: 15px;
    font-size: 15px;
}

.back {
    display: inline-block;
    margin-top: 20px;
    color: #315da8;
    font-weight: bold;
    text-decoration: none;
}
</style>
</head>

<body>

<div class="container">

    <h1>My Reminders</h1>
    <p>Manage your follow-ups and important activities.</p>

    <div class="card">

        <h2>Create New Reminder</h2>

        <form action="AddReminderServlet" method="post">

            <label>Select Contact</label>

            <select name="contactId" required>
                <option value="">Choose Contact</option>

                <% if (contacts != null) {
                    for (Contact contact : contacts) { %>

                    <option value="<%= contact.getContactId() %>">
                        <%= contact.getFullName() %>
                    </option>

                <%  }
                } %>

            </select>

            <label>Reminder Title</label>
            <input type="text" name="reminderTitle"
                   placeholder="Enter reminder title" required>

            <label>Reminder Date and Time</label>
            <input type="datetime-local" name="reminderDate" required>

            <label>Description</label>
            <textarea name="description"
                      placeholder="Enter reminder details"></textarea>

            <button type="submit">Save Reminder</button>

        </form>

    </div>

    <div class="card">

        <h2>Upcoming Reminders</h2>

        <% if (reminders == null || reminders.isEmpty()) { %>

            <p>No reminders available yet.</p>

        <% } else {
            for (Reminder reminder : reminders) { %>

            <div class="reminder">

                <h3><%= reminder.getReminderTitle() %></h3>

                <p>
                    <strong>Date:</strong>
                    <%= dateFormat.format(reminder.getReminderDate()) %>
                </p>

                <p>
                    <strong>Description:</strong>
                    <%= reminder.getDescription() == null
                        ? "No description" : reminder.getDescription() %>
                </p>

                <span class="status">
                    <%= reminder.getStatus() %>
                </span>
                
                <% if (!"Completed".equals(reminder.getStatus())) { %>

    <a href="UpdateReminderServlet?id=<%= reminder.getReminderId() %>"
       onclick="return confirm('Mark this reminder as completed?');"
       style="display:inline-block;
              margin-top:15px;
              padding:10px 18px;
              background:#198754;
              color:white;
              text-decoration:none;
              border-radius:6px;
              font-size:16px;">

        Mark as Completed

    </a>

<% } %>

            </div>

        <%  }
        } %>

    </div>

    <a href="dashboard.jsp" class="back">← Back to Dashboard</a>

</div>

</body>
</html>