<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="com.codtech.model.User" %>

<%
    User user = (User) session.getAttribute("loggedInUser");

    if (user == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Personal CRM Dashboard</title>

<style>

* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}

body {
    font-family: Arial, sans-serif;
    font-size: 18px;
    background: #f3f6fb;
    color: #263b5e;
}

.layout {
    display: flex;
    min-height: 100vh;
}

/* Sidebar */

.sidebar {
    width: 290px;
    background: #263b5e;
    color: white;
    padding: 35px 22px;
    flex-shrink: 0;
}

.logo {
    font-size: 28px;
    font-weight: bold;
    margin-bottom: 55px;
}

.sidebar h4 {
    color: #b8c8df;
    font-size: 15px;
    margin: 30px 10px 18px;
    text-transform: uppercase;
}

.sidebar a {
    display: block;
    color: white;
    text-decoration: none;
    padding: 17px 15px;
    border-radius: 9px;
    margin-bottom: 12px;
    font-size: 19px;
}

.sidebar a:hover,
.sidebar a.active {
    background: #42618e;
}

/* Main */

.main {
    flex: 1;
    min-width: 0;
}

.topbar {
    background: white;
    padding: 28px 45px;
    display: flex;
    justify-content: space-between;
    align-items: center;
    box-shadow: 0 2px 10px rgba(0,0,0,0.05);
}

.topbar h2 {
    font-size: 30px;
}

.logout {
    background: #e74c3c;
    color: white;
    text-decoration: none;
    padding: 14px 24px;
    border-radius: 8px;
    font-size: 18px;
    font-weight: bold;
}

.content {
    padding: 45px;
}

/* Welcome */

.welcome {
    background: linear-gradient(120deg, #263b5e, #426b9e);
    color: white;
    padding: 50px;
    border-radius: 17px;
    margin-bottom: 45px;
}

.welcome h1 {
    font-size: 40px;
    margin-bottom: 18px;
}

.welcome p {
    font-size: 21px;
    line-height: 1.8;
    color: #e4edf8;
}

/* Cards */

.section-title {
    font-size: 30px;
    margin-bottom: 28px;
}

.cards {
    display: grid;
    grid-template-columns: repeat(2, minmax(0, 1fr));
    gap: 30px;
}

.card {
    position: relative;
    background: white;
    padding: 38px;
    min-height: 240px;
    border-radius: 15px;
    box-shadow: 0 4px 18px rgba(0,0,0,0.07);
    border: 1px solid #e4eaf2;
    transition: 0.2s;
}

.card-link {
    position: absolute;
    inset: 0;
    z-index: 2;
    display: block;
    text-decoration: none;
}

.card:hover {
    transform: translateY(-5px);
}

.card {
    position: relative;
}

.card-link {
    position: absolute;
    inset: 0;
    z-index: 2;
    display: block;
    text-decoration: none;
}

.card:hover {
    transform: translateY(-5px);
}

.icon {
    font-size: 42px;
    margin-bottom: 22px;
}

.card h3 {
    font-size: 26px;
    margin-bottom: 17px;
}

.card p {
    color: #596b82;
    font-size: 19px;
    line-height: 1.8;
}

.status {
    display: inline-block;
    margin-top: 22px;
    background: #eaf1fa;
    color: #315b8d;
    padding: 10px 16px;
    border-radius: 25px;
    font-size: 15px;
    font-weight: bold;
}

.footer {
    text-align: center;
    padding: 30px;
    color: #65758b;
    font-size: 16px;
}

/* Responsive */

@media(max-width: 900px) {

    .layout {
        flex-direction: column;
    }

    .sidebar {
        width: 100%;
        padding: 22px;
    }

    .logo {
        margin-bottom: 20px;
    }

    .sidebar h4 {
        display: none;
    }

    .sidebar a {
        display: inline-block;
        margin: 5px;
    }

    .content {
        padding: 25px;
    }

    .cards {
        grid-template-columns: 1fr;
    }

    .welcome {
        padding: 30px;
    }

    .welcome h1 {
        font-size: 32px;
    }

    .topbar {
        padding: 20px;
    }

}

</style>

</head>

<body>

<div class="layout">

    <!-- Sidebar -->

    <aside class="sidebar">

        <div class="logo">Personal CRM</div>

        <h4>Main Menu</h4>

        <a href="dashboard.jsp" class="active">Dashboard</a>

        <a href="ViewContactsServlet">My Contacts</a>

        <a href="ViewContactsServlet">Interactions</a>

        <a href="ViewRemindersServlet">Reminders</a>

        <a href="CategoriesServlet">Categories</a>

        <h4>Account</h4>

        <a href="LogoutServlet">Logout</a>

    </aside>


    <!-- Main Content -->

    <main class="main">

        <div class="topbar">

            <h2>Dashboard</h2>

            <a href="LogoutServlet" class="logout">Logout</a>

        </div>


        <div class="content">

            <!-- Welcome Section -->

            <section class="welcome">

                <h1>Welcome, <%= user.getFullName() %>!</h1>

                <p>
                    Welcome to your Personal CRM workspace.
                    Organize your contacts, manage relationships
                    and never miss an important follow-up.
                </p>

            </section>


            <h2 class="section-title">Your Workspace</h2>

   <!-- Workspace Cards -->
<div class="cards">

    <!-- My Contacts Card -->
    <div class="card">
        <a href="ViewContactsServlet" class="card-link"
           aria-label="View My Contacts"></a>

        <div class="icon">👥</div>
        <h3>My Contacts</h3>
        <p>
            Add, organize, search and manage all
            your personal and professional contacts.
        </p>
        <span class="status">Contact Management</span>
    </div>

    <!-- Interactions Card -->
    <div class="card">
        <a href="ViewContactsServlet" class="card-link"
           aria-label="View Interactions"></a>

        <div class="icon">💬</div>
        <h3>Interactions</h3>
        <p>
            Maintain records of calls, meetings,
            emails and conversations.
        </p>
        <span class="status">Activity Tracking</span>
    </div>

    <!-- Reminders Card -->
    <div class="card">
        <a href="ViewRemindersServlet" class="card-link"
           aria-label="View Reminders"></a>

        <div class="icon">🔔</div>
        <h3>Reminders</h3>
        <p>
            Schedule important follow-ups and
            keep track of upcoming activities.
        </p>
        <span class="status">Follow-up Management</span>
    </div>

    <!-- Contact Categories Card -->
    <div class="card">
        <a href="CategoriesServlet" class="card-link"
           aria-label="View Contact Categories"></a>

        <div class="icon">📁</div>
        <h3>Contact Categories</h3>
        <p>
            Organize contacts into meaningful
            categories for easier management.
        </p>
        <span class="status">Smart Organization</span>
    </div>

</div>


        <!-- Footer -->

        <div class="footer">

            Personal CRM System | CODTECH Internship Project

        </div>
        
        </div>

    </main>

</div>

</body>
</html>