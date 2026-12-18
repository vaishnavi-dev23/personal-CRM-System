<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="com.codtech.model.Contact" %>
<%@ page import="com.codtech.model.Interaction" %>
<%@ page import="java.text.SimpleDateFormat" %>

<%
    if (session.getAttribute("loggedInUser") == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    Contact contact = (Contact) request.getAttribute("contact");
    List<Interaction> interactions =
            (List<Interaction>) request.getAttribute("interactions");

    if (contact == null) {
        response.sendRedirect("ViewContactsServlet");
        return;
    }

    SimpleDateFormat dateFormat =
            new SimpleDateFormat("dd MMM yyyy, hh:mm a");
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Contact Interactions | Personal CRM</title>

<style>
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}

body {
    font-family: Arial, sans-serif;
    background: #f1f5fa;
    color: #263b5e;
    font-size: 19px;
}

.container {
    width: 90%;
    max-width: 1200px;
    margin: 45px auto;
    background: white;
    padding: 45px;
    border-radius: 15px;
}

h1 {
    font-size: 36px;
    margin-bottom: 20px;
}

h2 {
    font-size: 27px;
    margin-bottom: 18px;
}

.contact-info {
    background: #eaf1fb;
    padding: 25px;
    border-radius: 10px;
    margin-bottom: 35px;
    line-height: 1.8;
}

label {
    display: block;
    margin-top: 22px;
    font-weight: bold;
}

select, textarea {
    width: 100%;
    padding: 16px;
    margin-top: 10px;
    font-size: 19px;
    border: 1px solid #cbd5e1;
    border-radius: 8px;
}

textarea {
    min-height: 120px;
}

button {
    margin-top: 22px;
    padding: 16px 30px;
    background: #2563eb;
    color: white;
    border: none;
    border-radius: 8px;
    font-size: 19px;
    cursor: pointer;
}

.interaction-card {
    background: #f8fafc;
    padding: 25px;
    margin-top: 20px;
    border-radius: 10px;
    border-left: 5px solid #2563eb;
    line-height: 1.8;
}

.back {
    display: inline-block;
    margin-top: 30px;
    color: #2563eb;
    text-decoration: none;
    font-size: 19px;
}
</style>
</head>

<body>

<div class="container">

    <h1>Contact Interactions</h1>

    <div class="contact-info">
        <h2><%= contact.getFullName() %></h2>
        <p>Company: <%= contact.getCompany() == null
                ? "Not provided" : contact.getCompany() %></p>
        <p>Email: <%= contact.getEmail() == null
                ? "Not provided" : contact.getEmail() %></p>
    </div>

    <h2>Add New Interaction</h2>

    <form action="AddInteractionServlet" method="post">

        <input type="hidden" name="contactId"
               value="<%= contact.getContactId() %>">

        <label>Interaction Type</label>

        <select name="interactionType" required>
            <option value="">Select Interaction</option>
            <option value="Call">Call</option>
            <option value="Meeting">Meeting</option>
            <option value="Email">Email</option>
            <option value="Message">Message</option>
            <option value="Other">Other</option>
        </select>

        <label>Description</label>

        <textarea name="description"
                  placeholder="Enter interaction details..."
                  required></textarea>

        <button type="submit">Save Interaction</button>

    </form>

    <br><br>

    <h2>Interaction History</h2>

    <%
        if (interactions != null && !interactions.isEmpty()) {
            for (Interaction interaction : interactions) {
    %>

    <div class="interaction-card">

        <h2><%= interaction.getInteractionType() %></h2>

        <p><strong>Date:</strong>
        <%= interaction.getInteractionDate() == null
                ? "Not available"
                : dateFormat.format(interaction.getInteractionDate()) %>
        </p>

        <p><strong>Description:</strong>
        <%= interaction.getDescription() == null
                ? "No description" : interaction.getDescription() %>
        </p>

    </div>

    <%
            }
        } else {
    %>

    <p>No interactions recorded for this contact yet.</p>

    <%
        }
    %>

    <a class="back" href="ViewContactsServlet">
        ← Back to My Contacts
    </a>

</div>

</body>
</html>