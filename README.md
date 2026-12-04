# Employee Leave Management System

A Java desktop app where employees ask for time off and an administrator approves or rejects the request. Everything is stored in MySQL.

**Live demo:** YOUR-LIVE-LINK

The demo is the real app, running on a small server and shown in your browser. A few things to know before you open it:

- It can take up to a minute to wake up if nobody has used it recently.
- It is one shared screen, so if someone else is using it at the same time, you will see what they are doing.
- The data resets whenever the server restarts.

## The problem

In a lot of small teams, leave is still arranged over WhatsApp, email or a chat in the corridor. Requests get lost, nobody is sure how many days someone has left, and a manager has no single place to see what is waiting for a decision.

## What it does

The app gives each side of that process its own screen.

**Employees can**
- see how many leave days they have left
- submit a request with a start date, an end date and a reason
- check whether each request is pending, approved or rejected

**Administrators can**
- see every pending request, along with who made it and why
- approve or reject a request with one click

Requests, statuses and balances are saved in a MySQL database, so nothing disappears when the app is closed.

## Built with

- Java (JDK 8 or later)
- Java Swing for the interface
- MySQL for the database
- JDBC, using `mysql-connector-j-9.0.0.jar`

## Running it on your own machine

You will need the JDK, MySQL Server, IntelliJ IDEA, and the MySQL Connector/J jar from the MySQL website.

1. Clone the repository.
   ```
   git clone https://github.com/sellwane7/HexSoftwares_Leave_Management_System.git
   ```
2. Create the database. Open MySQL Workbench or the MySQL command line and run the script in the `Database` file. It creates a database called `EmployeeLeaveManagement` with three tables (`users`, `leave_requests` and `leave_balances`) and adds two test accounts.
3. Open the project in IntelliJ and add the connector jar under File, Project Structure, Modules, Dependencies.
4. Open `DatabaseConnection.java` and change the MySQL username and password to match your own setup.
5. Run `Main.java`.

### Test accounts

| Role | Username | Password |
|---|---|---|
| Admin | admin | admin123 |
| Employee | employee1 | emp123 |

Choose the matching role on the login screen.

## Project structure

```
Main.java                 starts the app
src                       the login screen (LoginPage)
EmployeeDashboard.java    balance, request history, request button
LeaveRequestPage.java     the form for a new request
AdminDashboard.java       pending requests, approve and reject
DatabaseConnection.java   opens the MySQL connection
Database                  SQL script for the tables and test accounts
Dockerfile, start.sh      used to run the live demo
```

## Things I would improve

I built this during my HexSoftwares internship, and there are a few things I know are not production-ready yet:

- Passwords are stored as plain text. They should be hashed.
- The database credentials are written directly in `DatabaseConnection.java`. They belong in environment variables or a config file that stays out of Git.
- Leave balances are not yet deducted properly when a request is approved.
- Dates are typed in as text, so a date picker and some validation would help.
- Employees cannot be added from inside the app, only through the database.

## Author

Joyce Sellwane Mosia
