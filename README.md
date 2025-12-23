# 🚗 Vehicle Rental System — Database Design & SQL Queries

## 📌 Project Overview
This project implements a robust relational database design for a **Vehicle Rental System** using **PostgreSQL**. The system manages users, a diverse fleet of vehicles, and rental transactions while demonstrating core SQL concepts such as data integrity, relational mapping, and advanced querying.

---

## 🛠️ Database Schema Design

The system utilizes custom **ENUM** types to ensure data consistency across roles and statuses.

### 👤 Users Table
*Stores system users (Admins and Customers).*

| Field | Type | Constraints |
| :--- | :--- | :--- |
| `user_id` | SERIAL | **Primary Key** |
| `name` | VARCHAR(100) | NOT NULL |
| `email` | VARCHAR(100) | **Unique**, NOT NULL |
| `phone` | VARCHAR(20) | |
| `password` | TEXT | Hashed |
| `role` | `user_role` | ENUM ('Admin', 'Customer') |

### 🚘 Vehicles Table
*Stores details of the rental fleet.*

| Field | Type | Constraints |
| :--- | :--- | :--- |
| `vehicle_id` | SERIAL | **Primary Key** |
| `name` | VARCHAR(100) | NOT NULL |
| `type` | `vehicle_category`| ENUM ('car', 'bike', 'truck', 'van') |
| `model` | VARCHAR(50) | |
| `registration_number`| VARCHAR(20) | **Unique**, NOT NULL |
| `rental_price` | DECIMAL | NOT NULL |
| `status` | `vehicle_status` | ENUM ('available', 'rented', 'maintenance') |

### 📅 Bookings Table
*Tracks rental transactions and billing.*

| Field | Type | Constraints |
| :--- | :--- | :--- |
| `booking_id` | SERIAL | **Primary Key** |
| `user_id` | INTEGER | **Foreign Key** (Users) |
| `vehicle_id` | INTEGER | **Foreign Key** (Vehicles) |
| `start_date` | DATE | NOT NULL |
| `end_date` | DATE | NOT NULL |
| `status` | `booking_status` | ENUM ('pending', 'confirmed', 'completed', 'cancelled') |
| `total_cost` | DECIMAL | |

---

## 🔗 Table Relationships
- **One-to-Many:** One user can have multiple bookings.
- **One-to-Many:** One vehicle can be booked multiple times across different dates.
- **Integrity:** Foreign keys use `ON DELETE CASCADE` to maintain data consistency.



> 🌐 **View Entity Relationship Diagram (ERD):** [DrawSQL Diagram Link](https://drawsql.app/teams/faysal-ahmed/diagrams/vehicle-rental-system)

---

## 💾 SQL Concepts Demonstrated

### 1. Advanced Joins
Used `INNER JOIN` with table aliasing to generate human-readable reports combining customer names and vehicle details.

### 2. Subqueries & Logic
Implemented `NOT EXISTS` to identify "Cold Assets"—vehicles that have never been booked.

### 3. Data Filtering
Utilized complex `WHERE` clauses to filter inventory by both category and real-time availability.

### 4. Aggregation & Analytics
Applied `GROUP BY` and `HAVING` to identify high-demand vehicles (booked > 2 times) for business insights.

---

## 🚀 How to Run
1. **Setup Database:** Create a new database in PostgreSQL.
2. **Execute Schema:** Run the table creation scripts (including ENUM definitions).
3. **Seed Data:** Insert sample records into `Users`, `Vehicles`, and `Bookings`.
4. **Test Queries:** Run the provided SQL scripts to verify the logic and relationships.

---

## 📹 Viva Video Submission
The following video covers a walkthrough of the Primary/Foreign Key logic, the difference between `WHERE` and `HAVING`, and the implementation of `EXISTS`.

📺 [**Watch the Presentation**](https://drive.google.com/file/d/1f3scJc0_DOJGVw4sIzsunpKkLC0GWb4l/view?usp=sharing)

---

## 👨‍💻 Author
**Faysal Ahmed** *Database Design & SQL Development* **Submission Date:** December 23, 2025