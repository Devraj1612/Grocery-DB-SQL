# 🛒 Blinkit (Grocery) Database Management System – SQL Project

This project is a **SQL-only database management system** inspired by **Blinkit / Grocery delivery applications**.  
It demonstrates database schema design, data insertion, queries, triggers, and stored procedures for managing customers, products, orders, and deliveries.

---

## 📂 Project Structure

Blinkit_DB_Project/
│── schema.sql # Database schema (tables, relationships)
│── data.sql # Sample data (customers, products, orders, etc.)
│── queries.sql # Reporting & analytics queries
│── triggers.sql # Triggers, views, and stored procedures
│── README.md # Project documentation


---

## 🏗️ Database Schema

Entities and relationships:

- **Customers** → Places **Orders**
- **Orders** → Contain **Order_Items** → Linked to **Products**
- **Products** → Belong to **Categories**
- **Orders** → Assigned to **Delivery_Partners** via **Deliveries**

### ER Diagram (Conceptual)
Customers ----< Orders ----< Order_Items >---- Products ----< Categories
|
v
Deliveries ---- Delivery_Partners


---

## ⚡ Features

- Manage **customers, products, categories, and orders**  
- Track **deliveries and delivery partners**  
- **Triggers**: Auto-reduce stock when orders are placed  
- **Views**: Customer order history  
- **Stored Procedure**: Generate monthly sales report  

---

## 🚀 How to Run

### 1️⃣ Start MySQL and create database
```sql
CREATE DATABASE blinkit_db;
USE blinkit_db;
