# 🎟️ Online Ticket Booking System


![Java](https://img.shields.io/badge/Java-17-orange?style=for-the-badge&logo=openjdk)
![Spring MVC](https://img.shields.io/badge/Spring-MVC-6DB33F?style=for-the-badge&logo=spring)
![Hibernate](https://img.shields.io/badge/Hibernate-59666C?style=for-the-badge&logo=hibernate)
![MySQL](https://img.shields.io/badge/MySQL-4479A1?style=for-the-badge&logo=mysql)
![Maven](https://img.shields.io/badge/Maven-C71A36?style=for-the-badge&logo=apachemaven)
![Tomcat](https://img.shields.io/badge/Tomcat-F8DC75?style=for-the-badge&logo=apachetomcat)
![JSP](https://img.shields.io/badge/JSP-Java-blue?style=for-the-badge)
![License](https://img.shields.io/badge/License-MIT-green?style=for-the-badge)

A full-stack **Online Ticket Booking System** built using **Java, Spring MVC, Hibernate (JPA), MySQL, JSP, and Apache Tomcat**. The application enables users to browse events, book tickets, generate e-tickets, and allows administrators to manage events and bookings through a dedicated dashboard.

---

## ✨ Features

### 👤 User Module
- User Registration & Login
- User Dashboard
- Browse Available Events
- Search Events
- View Event Details
- Book Tickets
- Real-time Price Calculation
- E-Ticket Generation
- Booking History
- User Profile Management

### 👨‍💼 Admin Module
- Admin Login
- Dashboard Analytics
- Add New Events
- Edit Events
- Delete Events
- Manage Bookings
- Manage Customers
- View Revenue Statistics

---

## 🛠️ Tech Stack

| Technology | Used |
|------------|------|
| Java | ☕ |
| Spring MVC | ✅ |
| Hibernate (JPA) | ✅ |
| JSP | ✅ |
| HTML5 | ✅ |
| CSS3 | ✅ |
| Bootstrap | ✅ |
| JavaScript | ✅ |
| MySQL | ✅ |
| Maven | ✅ |
| Apache Tomcat 7 | ✅ |
| Eclipse IDE | ✅ |

---

## 📁 Project Structure

```
OnlineTicketBookingSystem
│
├── src/main/java
│   ├── controller
│   ├── dao
│   ├── model
│
├── src/main/webapp
│   ├── WEB-INF
│   │   ├── views
│   │   ├── web.xml
│   │   └── spring-servlet.xml
│
├── pom.xml
└── config.xml
```

---

## ⚙️ Installation Guide

### 1️⃣ Clone Repository

```bash
git clone https://github.com/Prajakta-rcpit/Online-Ticket-Booking--Java-Spring.git
```

### 2️⃣ Import into Eclipse

- File → Import
- Existing Maven Project

### 3️⃣ Create Database

```sql
CREATE DATABASE project;
```

### 4️⃣ Import Database

Import the provided SQL file into MySQL.

### 5️⃣ Update Database Credentials

Modify `config.xml`

```xml
<property name="driverClassName" value="com.mysql.cj.jdbc.Driver"/>

<property name="url"
value="jdbc:mysql://localhost:3306/project"/>

<property name="username"
value="root"/>

<property name="password"
value="YOUR_PASSWORD"/>
```

### 6️⃣ Run the Project

- Apache Tomcat 7
- URL

```
http://localhost:8080/OnlineTicketBookingSystem/
```

---

# 📸 Application Screenshots

## 🏠 User Dashboard

> Replace with: `images/user-dashboard.png`

![User Dashboard](images/user-dashboard.png)

---

## 🎫 Available Events

> Replace with: `images/events.png`

![Available Events](images/events.png)

---

## 📅 Event Details

> Replace with: `images/event-details.png`

![Event Details](images/event-details.png)

---

## 💳 Ticket Booking

> Replace with: `images/booking.png`

![Booking](images/booking.png)

---

## 🎟️ E-Ticket

> Replace with: `images/e-ticket.png`

![E Ticket](images/e-ticket.png)

---

## 👨‍💼 Admin Dashboard

> Replace with: `images/admin-dashboard.png`

![Admin Dashboard](images/admin-dashboard.png)

---

## 📊 Event Management

> Replace with: `images/event-management.png`

![Event Management](images/event-management.png)

---

# 🗄️ Database

The project uses **MySQL** with Hibernate ORM.

Main Tables:

- User
- Event
- Booking
- Payment
- Ticket
- Feedback

---

# 🚀 Future Enhancements

- Online Payment Gateway Integration
- QR Code Ticket Verification
- Email Notifications
- OTP Authentication
- Seat Selection
- Event Categories
- Ticket Cancellation & Refund
- Reports & Analytics

---

# 👩‍💻 Author

**Prajakta Mahajan**

GitHub:
https://github.com/Prajakta-rcpit

Repository:
https://github.com/Prajakta-rcpit/Online-Ticket-Booking--Java-Spring

