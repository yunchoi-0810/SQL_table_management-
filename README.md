# 💾 RMIT Database Project – eCommerce System

## 📘 Overview
This project implements a **relational database system for an eCommerce business**.  
It was developed as part of the RMIT Diploma of Information Technology course (ICTDBS506 / ICTWEB451 – Database Design & Implementation).  
The goal is to design, implement, and test a **fully normalized SQL database** that supports product management, order processing, and customer interactions.

---

## 🧩 Project Structure

| File Name | Description |
|------------|--------------|
| `s4153036_s4172226_createdatabase.sql` | Creates and initializes the project database schema |
| `s4153036_s4172226_createtables.sql` | Defines tables, primary keys, foreign keys, and constraints |
| `s4153036_s417222_insterdata.sql` | Inserts sample data into all tables for testing |

---

## 🧱 Database Summary

**Database Name:** `s4153036_s4172226`  
**Developers:**  
- 🧑‍💻 *Yun Choi (s4153036)*  
- 👩‍💻 *Ana Sophia Dimaano (s4172226)*  

**Business Theme:**  
Small-scale **Tech Products eCommerce Platform**, handling customers, products, suppliers, orders, reviews, and wishlists.

---

## 📊 Entity–Relationship Overview

### Core Entities
| Table | Description |
|--------|-------------|
| **Categories** | Product classification (Computers, Audio, Peripherals, etc.) |
| **Suppliers** | Information about external product suppliers |
| **Products** | Detailed list of items for sale, including category and supplier linkage |
| **Customers** | Registered customer information with membership status |
| **Orders** | Order details for each customer |
| **OrderDetails** | Junction table connecting orders and products |
| **Reviews** | Product reviews from customers |
| **Wishlist** | Products saved by customers for future purchase consideration |

---

## 🔗 Relationships
- `Products` → `Categories` (Many-to-One)  
- `Products` → `Suppliers` (Many-to-One)  
- `Orders` → `Customers` (Many-to-One)  
- `OrderDetails` → `Orders` & `Products` (Many-to-One)  
- `Reviews` → `Products` & `Customers` (Many-to-One)  
- `Wishlist` → `Customers` & `Products` (Many-to-Many via unique pair constraint)

**Referential Integrity:**  
All relationships use **FOREIGN KEY constraints** with cascading updates and safe deletions (`ON DELETE CASCADE` or `SET NULL`).

---

## ⚙️ Setup Instructions

### 1️⃣ Create the Database
```sql
SOURCE s4153036_s4172226_createdatabase.sql;
