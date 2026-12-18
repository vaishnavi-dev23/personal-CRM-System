<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Login - Personal CRM</title>

<style>
body {
    font-family: Arial, sans-serif;
    background: #eef2f7;
    display: flex;
    justify-content: center;
    align-items: center;
    height: 100vh;
}

.container {
    background: white;
    padding: 35px;
    width: 350px;
    border-radius: 12px;
    box-shadow: 0 4px 15px rgba(0,0,0,0.1);
}

h2 {
    text-align: center;
    color: #263b5e;
}

input {
    width: 100%;
    padding: 11px;
    margin: 12px 0;
    border: 1px solid #ccc;
    border-radius: 6px;
    box-sizing: border-box;
}

button {
    width: 100%;
    padding: 12px;
    background: #263b5e;
    color: white;
    border: none;
    border-radius: 6px;
    cursor: pointer;
    margin-top: 10px;
}

button:hover {
    background: #1b2c48;
}

p {
    text-align: center;
}

a {
    color: #263b5e;
    text-decoration: none;
}

.error {
    color: red;
    text-align: center;
}

.success {
    color: green;
    text-align: center;
}
</style>

</head>

<body>

<div class="container">

    <h2>Welcome Back!</h2>

    <% if ("invalid".equals(request.getParameter("error"))) { %>
        <p class="error">Invalid email or password!</p>
    <% } %>

    <% if ("registered".equals(request.getParameter("success"))) { %>
        <p class="success">Registration successful! Please login.</p>
    <% } %>

    <form action="LoginServlet" method="post">

        <input type="email" name="email"
               placeholder="Email Address" required>

        <input type="password" name="password"
               placeholder="Password" required>

        <button type="submit">Login</button>

    </form>

    <p>Don't have an account?
        <a href="register.jsp">Register</a>
    </p>

</div>

</body>
</html>