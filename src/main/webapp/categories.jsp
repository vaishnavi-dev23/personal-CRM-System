<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="java.util.Map" %>
<%@ page import="java.util.HashMap" %>
<%@ page import="com.codtech.model.Contact" %>

<%
    if (session.getAttribute("loggedInUser") == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    List<Contact> contacts =
            (List<Contact>) request.getAttribute("contacts");

    Map<String, Integer> categoryCounts = new HashMap<>();

    String[] categories = {
        "Family", "Friends", "Professional", "Business", "Other"
    };

    for (String category : categories) {
        categoryCounts.put(category, 0);
    }

    if (contacts != null) {
        for (Contact contact : contacts) {
            String category = contact.getCategory();

            if (categoryCounts.containsKey(category)) {
                categoryCounts.put(
                    category, categoryCounts.get(category) + 1
                );
            }
        }
    }
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Categories - Personal CRM</title>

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

.category-grid {
    display: grid;
    grid-template-columns: repeat(auto-fit, minmax(230px, 1fr));
    gap: 22px;
    margin-top: 30px;
}

.category-card {
    background: white;
    padding: 28px;
    border-radius: 12px;
    box-shadow: 0 3px 12px rgba(0,0,0,0.07);
    text-align: center;
}

.category-card h2 {
    font-size: 23px;
    color: #315da8;
}

.count {
    font-size: 38px;
    font-weight: bold;
    margin: 15px 0;
}

.category-card a {
    display: inline-block;
    padding: 11px 20px;
    background: #315da8;
    color: white;
    text-decoration: none;
    border-radius: 7px;
    font-size: 16px;
}

.back {
    display: inline-block;
    margin-top: 30px;
    color: #315da8;
    font-weight: bold;
    text-decoration: none;
}
</style>
</head>

<body>

<div class="container">

    <h1>Contact Categories</h1>

    <p>Organize and explore your contacts by category.</p>

    <div class="category-grid">

        <% for (String category : categories) { %>

            <div class="category-card">

                <h2><%= category %></h2>

                <div class="count">
                    <%= categoryCounts.get(category) %>
                </div>

                <p>Contacts</p>

                <a href="CategoryFilterServlet?category=<%= category %>">
                    View Contacts
                </a>

            </div>

        <% } %>

    </div>

    <a href="dashboard.jsp" class="back">
        ← Back to Dashboard
    </a>

</div>

</body>
</html>