# 🗓️ Employee Leave Management System

> A Java Swing desktop application that enables employees to submit leave requests and administrators to approve or reject them — all backed by a MySQL database.

---

## 📋 Table of Contents

- [About the Project](#about-the-project)
- [Demo](#demo)
- [Features](#features)
- [Technologies Used](#technologies-used)
- [Prerequisites](#prerequisites)
- [Getting Started](#getting-started)
- [Database Setup](#database-setup)
- [Usage](#usage)
- [Documentation](#documentation)
- [Project Structure](#project-structure)
- [Contributing](#contributing)
- [Author](#author)

---

## 📖 About the Project

The **Employee Leave Management System** is a desktop-based Java application built during the HexSoftwares internship. It provides two separate dashboards — one for employees and one for administrators — making it easy to manage leave requests, approvals, and leave balances from a clean graphical interface.

---

## 🎬 Demo

<!-- 🔧 FILL IN: Add a screenshot of the Employee Dashboard and/or Admin Dashboard -->
<!-- ![Employee Dashboard](./screenshots/employee-dashboard.png) -->
<!-- ![Admin Dashboard](./screenshots/admin-dashboard.png) -->

> 📌 *Demo screenshots will be added here.*

---

## ✅ Features

### 👤 Employee Features
- View available leave balances
- Submit leave requests (start date, end date, and reason)
- Track the status of submitted requests: *Pending*, *Approved*, or *Rejected*

### 🔑 Admin Features
- View all pending leave requests from all employees
- Approve or reject requests — status updates automatically in the database

### 🗄️ Database-Driven
- Leave balances tracked and updated in real time
- All leave requests and statuses persisted in MySQL

---

## 🛠️ Technologies Used

| Technology | Details |
|---|---|
| Java (JDK 8+) | Core application language |
| Java Swing | GUI for Employee and Admin Dashboards |
| MySQL | Database for leave records and balances |
| JDBC | `mysql-connector-j-9.0.0.jar` |
| IntelliJ IDEA | IDE used for development |

---

## ⚙️ Prerequisites

- [Java JDK 8+](https://www.oracle.com/java/technologies/downloads/)
- [MySQL Server](https://dev.mysql.com/downloads/mysql/)
- [IntelliJ IDEA](https://www.jetbrains.com/idea/download/)
- `mysql-connector-j-9.0.0.jar`

---

## 🚀 Getting Started

### 1. Clone the Repository

```bash
git clone https://github.com/sellwane7/HexSoftwares_Leave_Management_System.git
cd HexSoftwares_Leave_Management_System
```

### 2. Add MySQL Connector JAR

In IntelliJ: **File → Project Structure → Modules → Dependencies → + → JARs** → Add `mysql-connector-j-9.0.0.jar`

### 3. Set Up the Database

See [Database Setup](#database-setup) below.

### 4. Update Connection Details

Open `DatabaseConnection.java` and update your credentials:

```java
private static final String URL = "jdbc:mysql://localhost:3306/leave_management";
private static final String USER = "your_mysql_username";
private static final String PASSWORD = "your_mysql_password";
```

### 5. Run the Application

Open `Main.java` → Click **Run**.

---

## 🗄️ Database Setup

1. Open MySQL Workbench or the MySQL CLI
2. Run the SQL script found in the `Database` file in this repository
3. The script creates the required tables: employees, leave_requests, leave_balances

---

## 📌 Usage

**As an Employee:**
1. Log in using your employee credentials
2. View your leave balance on the Employee Dashboard
3. Submit a new leave request by filling in the form
4. Check the status of your requests at any time

**As an Admin:**
1. Log in using admin credentials
2. View all pending requests on the Admin Dashboard
3. Click **Approve** or **Reject** to action each request

---

## 📄 Documentation

<!-- 🔧 FILL IN: Add links to your system design, database schema, or user manual -->
<!-- - [System Design](./docs/system-design.pdf) -->
<!-- - [Database Schema](./docs/schema.png) -->

> 📌 *Documentation will be added to the `/docs` folder.*

---

## 📁 Project Structure

```
HexSoftwares_Leave_Management_System/
│
├── Main.java                   # Entry point
├── DatabaseConnection.java     # MySQL connection handler
├── AdminDashboard.java         # Admin UI and logic
├── EmployeeDashboard.java      # Employee UI and logic
├── LeaveRequestPage.java       # Leave request form
├── Database                    # SQL setup script
├── src/                        # Additional source files
└── README.md
```

---

## 🤝 Contributing

1. Fork the repository
2. Create a branch: `git checkout -b feature/your-feature`
3. Commit: `git commit -m "Add your feature"`
4. Push: `git push origin feature/your-feature`
5. Open a Pull Request

---

## 👩‍💻 Author

**Joyce Sellwane Mosia**
- GitHub: [@sellwane7](https://github.com/sellwane7)
<!-- 🔧 FILL IN: -->
<!-- - LinkedIn: [Your LinkedIn](https://linkedin.com/in/yourprofile) -->

---

*Developed as part of the HexSoftwares Internship Programme*
```

---
---
