# Personal CRM System

Personal CRM System is a Java-based web application designed to manage personal and professional contacts efficiently. It allows users to store contact details, track interactions, organize contacts by categories, and manage reminders.

## Features

- User Registration and Login
- Secure password storage using BCrypt
- User Dashboard
- Add, View, Edit and Delete Contacts
- Search and Filter Contacts
- Manage Contact Categories
- Record Contact Interactions
- Create and Manage Reminders
- Mark Reminders as Completed
- Session-based User Authentication

## Technologies Used

- Java 21
- Jakarta Servlets 6.0
- JSP
- HTML and CSS
- JDBC
- MySQL
- Maven
- Apache Tomcat 10.1
- BCrypt

## Project Structure

- `controller` – Handles servlet requests and application logic.
- `dao` – Handles database operations.
- `model` – Contains application model classes.
- `util` – Contains database connection utility.
- `src/main/webapp` – Contains JSP pages and web resources.

## Database

Database Name: `personal_crm`

Main Tables:
- users
- contacts
- interactions
- reminders

Configure your MySQL database credentials in the database connection utility before running the application.

## How to Run

1. Install JDK 21, MySQL, Maven and Apache Tomcat 10.1.
2. Import the project into Eclipse IDE as an existing Maven project.
3. Create the `personal_crm` database and required tables.
4. Configure the database connection.
5. Run the project on Apache Tomcat.
6. Open the application in your browser.

## Author
## Internship Details

- Organization: CODTECH
- Intern ID: CIS903
- Task: Task 2 – Personal CRM System
Developed as part of the CODTECH Internship Task 2.
