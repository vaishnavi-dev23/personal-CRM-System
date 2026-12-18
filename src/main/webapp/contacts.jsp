
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="com.codtech.model.Contact" %>

<%
    if (session.getAttribute("loggedInUser") == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    List<Contact> contacts =
        (List<Contact>) request.getAttribute("contacts");
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>My Contacts | Personal CRM</title>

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

.header {
    background: #263b5e;
    color: white;
    padding: 30px 55px;
    display: flex;
    justify-content: space-between;
    align-items: center;
}

.header h2 {
    font-size: 30px;
}

.header a {
    color: white;
    text-decoration: none;
    background: #426b9e;
    padding: 15px 25px;
    border-radius: 9px;
    font-size: 19px;
}

.container {
    width: 92%;
    max-width: 1400px;
    margin: 50px auto;
}

.container h1 {
    font-size: 38px;
    margin-bottom: 15px;
}

.subtitle {
    font-size: 21px;
    color: #687990;
    margin-bottom: 35px;
}

.add-btn {
    display: inline-block;
    background: #263b5e;
    color: white;
    text-decoration: none;
    padding: 17px 30px;
    border-radius: 9px;
    font-size: 20px;
    font-weight: bold;
    margin-bottom: 30px;
}

.contact-card {
    background: white;
    padding: 30px;
    margin-bottom: 22px;
    border-radius: 14px;
    box-shadow: 0 4px 15px rgba(0,0,0,0.06);
}

.contact-card h2 {
    font-size: 27px;
    margin-bottom: 18px;
}

.contact-card p {
    font-size: 19px;
    margin-bottom: 12px;
    line-height: 1.5;
}

.category {
    display: inline-block;
    background: #e5edf8;
    padding: 8px 16px;
    border-radius: 20px;
    font-size: 17px;
    margin-top: 8px;
}

.empty {
    background: white;
    padding: 45px;
    border-radius: 14px;
    text-align: center;
    font-size: 21px;
}

@media(max-width: 750px) {
    .header {
        flex-direction: column;
        gap: 20px;
        padding: 25px;
    }

    .container {
        width: 94%;
    }

    .container h1 {
        font-size: 30px;
    }
}
</style>
</head>

<body>

<div class="header">
    <h2>Personal CRM System</h2>
    <a href="dashboard.jsp">← Back to Dashboard</a>
</div>

<div class="container">

    <h1>My Contacts</h1>

    <p class="subtitle">
        Manage and view all your personal and professional contacts.
    </p>

    <a href="addContact.jsp" class="add-btn">
        + Add New Contact
    </a>
    
    <form action="SearchContactsServlet" method="get"
      style="margin-bottom:30px; display:flex; gap:15px;">

    <input type="text"
           name="keyword"
           placeholder="Search by name, email or company..."
           value="<%= request.getAttribute("keyword") == null ? "" : request.getAttribute("keyword") %>"
           style="flex:1; padding:18px; font-size:19px;
                  border:1px solid #ccc; border-radius:8px;">

    <button type="submit"
            style="padding:15px 30px; font-size:19px;
                   background:#2563eb; color:white;
                   border:none; border-radius:8px; cursor:pointer;">
        Search
    </button>

    <a href="ViewContactsServlet"
       style="padding:15px 25px; background:#64748b;
              color:white; text-decoration:none;
              border-radius:8px;">
        Reset
    </a>

</form>

 <form action="CategoryFilterServlet" method="get"
      style="margin-bottom:30px;">

    <select name="category"
            style="padding:17px; font-size:19px;
                   width:100%; border:1px solid #ccc;
                   border-radius:8px;">

        <option value="">Select Category</option>
        <option value="Family">Family</option>
        <option value="Friends">Friends</option>
        <option value="Professional">Professional</option>
        <option value="Business">Business</option>
        <option value="Other">Other</option>

    </select>

    <button type="submit"
            style="margin-top:12px; padding:15px 30px;
                   font-size:19px; background:#2563eb;
                   color:white; border:none;
                   border-radius:8px; cursor:pointer;">
        Filter Category
    </button>

</form>

    <%
        if (contacts != null && !contacts.isEmpty()) {
            for (Contact contact : contacts) {
    %>

    <div class="contact-card">

        <h2><%= contact.getFullName() %></h2>

        <p><strong>Email:</strong>
            <%= contact.getEmail() == null ? "Not provided" : contact.getEmail() %>
        </p>

        <p><strong>Phone:</strong>
            <%= contact.getPhone() == null ? "Not provided" : contact.getPhone() %>
        </p>

        <p><strong>Company:</strong>
            <%= contact.getCompany() == null ? "Not provided" : contact.getCompany() %>
        </p>

        <p><strong>Address:</strong>
            <%= contact.getAddress() == null ? "Not provided" : contact.getAddress() %>
        </p>

        <p><strong>Notes:</strong>
            <%= contact.getNotes() == null ? "No notes" : contact.getNotes() %>
        </p>

        <span class="category">
            <%= contact.getCategory() == null ? "Other" : contact.getCategory() %>
        </span>
        
        <a href="EditContactServlet?id=<%= contact.getContactId() %>"
   style="display:inline-block;
          margin-top:15px;
          padding:12px 25px;
          background:#2563eb;
          color:white;
          text-decoration:none;
          border-radius:8px;
          font-size:19px;">
    Edit Contact
</a>

<a href="DeleteContactServlet?id=<%= contact.getContactId() %>"
   onclick="return confirm('Are you sure you want to delete this contact?');"
   style="display:inline-block;
          margin-top:15px;
          margin-left:10px;
          padding:12px 25px;
          background:#dc2626;
          color:white;
          text-decoration:none;
          border-radius:8px;
          font-size:19px;">
    Delete Contact
</a>

<a href="ViewInteractionsServlet?id=<%= contact.getContactId() %>"
   style="display:inline-block;
          margin-top:15px;
          margin-left:10px;
          padding:12px 25px;
          background:#0f766e;
          color:white;
          text-decoration:none;
          border-radius:8px;
          font-size:19px;">
    View Interactions
</a>

    </div>

    <%
            }
        } else {
    %>

    <div class="empty">
        <h2>No Contacts Found!</h2>
        <p>You have not added any contacts yet.</p>
        <p>Click on Add New Contact to get started.</p>
    </div>

    <%
        }
    %>

</div>

</body>
</html>