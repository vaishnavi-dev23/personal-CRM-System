<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%
    if (session.getAttribute("loggedInUser") == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    String error = request.getParameter("error");
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Add Contact | Personal CRM</title>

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
    font-size: 20px;
}

/* Header */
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
    font-size: 20px;
    background: #426b9e;
    padding: 15px 25px;
    border-radius: 9px;
}

/* Main container */
.container {
    width: 90%;
    max-width: 1200px;
    margin: 55px auto;
    padding: 55px;
    background: white;
    border-radius: 18px;
    box-shadow: 0 5px 25px rgba(0,0,0,0.07);
}

.container h1 {
    font-size: 38px;
    margin-bottom: 15px;
    color: #263b5e;
}

.subtitle {
    color: #687990;
    font-size: 21px;
    margin-bottom: 45px;
    line-height: 1.6;
}

/* Form */
.form-grid {
    display: grid;
    grid-template-columns: 1fr 1fr;
    gap: 32px;
}

.form-group {
    display: flex;
    flex-direction: column;
}

.full {
    grid-column: 1 / -1;
}

label {
    font-size: 21px;
    font-weight: bold;
    margin-bottom: 14px;
    color: #263b5e;
}

input, select, textarea {
    padding: 19px;
    border: 2px solid #d7dfeb;
    border-radius: 10px;
    font-size: 20px;
    width: 100%;
    font-family: Arial, sans-serif;
    background: #fbfcfe;
    color: #263b5e;
}

input, select {
    min-height: 65px;
}

input:focus, select:focus, textarea:focus {
    outline: none;
    border-color: #426b9e;
    background: white;
    box-shadow: 0 0 0 3px rgba(66,107,158,0.12);
}

input::placeholder, textarea::placeholder {
    color: #8795a8;
}

textarea {
    resize: vertical;
    min-height: 160px;
    line-height: 1.6;
}

/* Buttons */
.buttons {
    margin-top: 45px;
    display: flex;
    gap: 20px;
}

button {
    background: #263b5e;
    color: white;
    border: none;
    padding: 19px 38px;
    border-radius: 10px;
    font-size: 21px;
    font-weight: bold;
    cursor: pointer;
}

button:hover {
    background: #426b9e;
}

.cancel {
    background: #e9eef5;
    color: #263b5e;
    padding: 19px 38px;
    border-radius: 10px;
    text-decoration: none;
    font-size: 21px;
    font-weight: bold;
}

.cancel:hover {
    background: #dce5f0;
}

.error {
    color: #b42318;
    background: #fdecea;
    padding: 18px;
    border-radius: 9px;
    margin-bottom: 25px;
    font-size: 19px;
}

.required-note {
    color: #718096;
    font-size: 17px;
    margin-top: 30px;
}

/* Responsive */
@media(max-width: 750px) {

    .header {
        padding: 22px;
        flex-direction: column;
        gap: 20px;
    }

    .container {
        width: 94%;
        margin: 25px auto;
        padding: 25px;
    }

    .form-grid {
        grid-template-columns: 1fr;
    }

    .full {
        grid-column: auto;
    }

    .container h1 {
        font-size: 30px;
    }

    .buttons {
        flex-direction: column;
    }

    button, .cancel {
        text-align: center;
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

    <h1>Add New Contact</h1>

    <p class="subtitle">
        Save important people and manage your personal
        and professional relationships in one place.
    </p>

    <% if ("failed".equals(error)) { %>
        <div class="error">
            Unable to add contact. Please try again.
        </div>
    <% } %>

    <form action="AddContactServlet" method="post">

        <div class="form-grid">

            <div class="form-group">
                <label>Full Name *</label>
                <input type="text" name="fullName"
                    placeholder="Enter full name" required>
            </div>

            <div class="form-group">
                <label>Email Address</label>
                <input type="email" name="email"
                    placeholder="Enter email address">
            </div>

            <div class="form-group">
                <label>Phone Number</label>
                <input type="tel" name="phone"
                    placeholder="Enter phone number">
            </div>

            <div class="form-group">
                <label>Company / Organization</label>
                <input type="text" name="company"
                    placeholder="Enter company name">
            </div>

            <div class="form-group">
                <label>Contact Category</label>
                <select name="category">
                    <option value="">Select Category</option>
                    <option value="Family">Family</option>
                    <option value="Friends">Friends</option>
                    <option value="Professional">Professional</option>
                    <option value="Business">Business</option>
                    <option value="Other">Other</option>
                </select>
            </div>

            <div class="form-group">
                <label>Address</label>
                <input type="text" name="address"
                    placeholder="Enter complete address">
            </div>

            <div class="form-group full">
                <label>Additional Notes</label>
                <textarea name="notes"
                    placeholder="Write additional information about this contact..."></textarea>
            </div>

        </div>

        <p class="required-note">* Full Name is a required field.</p>

        <div class="buttons">
            <button type="submit">Save Contact</button>
            <a href="dashboard.jsp" class="cancel">Cancel</a>
        </div>

    </form>

</div>

</body>
</html>