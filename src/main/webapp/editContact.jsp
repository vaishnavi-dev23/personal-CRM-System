<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="com.codtech.model.Contact" %>

<%
    Contact contact = (Contact) request.getAttribute("contact");

    if (contact == null) {
        response.sendRedirect("ViewContactsServlet");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Edit Contact</title>

<style>
body {
    font-family: Arial, sans-serif;
    background: #f1f5f9;
    margin: 0;
    padding: 40px;
    font-size: 20px;
}

.container {
    max-width: 1000px;
    margin: auto;
    background: white;
    padding: 45px;
    border-radius: 15px;
}

h1 {
    font-size: 38px;
    color: #1e293b;
}

label {
    display: block;
    margin-top: 22px;
    font-weight: bold;
}

input, select, textarea {
    width: 100%;
    padding: 17px;
    margin-top: 10px;
    font-size: 19px;
    border: 1px solid #cbd5e1;
    border-radius: 8px;
    box-sizing: border-box;
}

textarea {
    min-height: 130px;
}

button {
    margin-top: 30px;
    padding: 17px 35px;
    background: #2563eb;
    color: white;
    border: none;
    border-radius: 8px;
    font-size: 20px;
    cursor: pointer;
}

.back {
    margin-left: 15px;
    color: #2563eb;
    text-decoration: none;
}
</style>
</head>

<body>

<div class="container">

<h1>Edit Contact</h1>
<p>Update your contact information below.</p>

<form action="UpdateContactServlet" method="post">

<input type="hidden" name="contactId"
       value="<%= contact.getContactId() %>">

<label>Full Name</label>
<input type="text" name="fullName"
       value="<%= contact.getFullName() %>" required>

<label>Email</label>
<input type="email" name="email"
       value="<%= contact.getEmail() == null ? "" : contact.getEmail() %>">

<label>Phone</label>
<input type="text" name="phone"
       value="<%= contact.getPhone() == null ? "" : contact.getPhone() %>">

<label>Company</label>
<input type="text" name="company"
       value="<%= contact.getCompany() == null ? "" : contact.getCompany() %>">

<label>Category</label>
<select name="category">
    <option value="Family" <%= "Family".equals(contact.getCategory()) ? "selected" : "" %>>Family</option>
    <option value="Friends" <%= "Friends".equals(contact.getCategory()) ? "selected" : "" %>>Friends</option>
    <option value="Professional" <%= "Professional".equals(contact.getCategory()) ? "selected" : "" %>>Professional</option>
    <option value="Business" <%= "Business".equals(contact.getCategory()) ? "selected" : "" %>>Business</option>
    <option value="Other" <%= "Other".equals(contact.getCategory()) ? "selected" : "" %>>Other</option>
</select>

<label>Address</label>
<input type="text" name="address"
       value="<%= contact.getAddress() == null ? "" : contact.getAddress() %>">

<label>Notes</label>
<textarea name="notes"><%= contact.getNotes() == null ? "" : contact.getNotes() %></textarea>

<button type="submit">Update Contact</button>

<a class="back" href="ViewContactsServlet">Cancel</a>

</form>

</div>

</body>
</html>