# 📚 Bookstore SQL Database Project

This project demonstrates the design and analysis of a **relational database for a bookstore** using **PostgreSQL and SQL**.  
The objective of this project is to practice **database design, table relationships, and SQL-based data analysis**.

The database stores information about books, customers, and orders, allowing us to analyze sales, customer behavior, and inventory.

---

# 📊 Project Overview

The bookstore database simulates a real-world bookstore management system where we can:

- Store book details such as title, author, genre, price, and stock
- Maintain customer information
- Track orders placed by customers
- Analyze sales and purchasing patterns

The project focuses on **SQL queries to extract insights from relational data**.

---

# 🗂 Database Structure

The database consists of **three main tables**:

## 1️⃣ Books

Stores information about books available in the store.

| Column | Description |
|------|-------------|
| book_id | Primary Key |
| title | Book title |
| author | Author of the book |
| genre | Category of the book |
| published_year | Year of publication |
| price | Price of the book |
| stock | Available inventory |

---

## 2️⃣ Customers

Contains customer information.

| Column | Description |
|------|-------------|
| customer_id | Primary Key |
| name | Customer name |
| email | Customer email |
| phone | Phone number |
| city | Customer city |
| country | Customer country |

---

## 3️⃣ Orders

Tracks book purchases made by customers.

| Column | Description |
|------|-------------|
| order_id | Primary Key |
| customer_id | Foreign Key referencing Customers |
| book_id | Foreign Key referencing Books |
| order_date | Date of purchase |
| quantity | Number of books ordered |
| total_amount | Total order value |

---

# 🔗 Entity Relationship Diagram

The ER diagram represents the relationships between the tables.

- One **customer can place multiple orders**
- One **book can appear in multiple orders**
- The **Orders table links Customers and Books**

*(Insert ER diagram image here)*

---

# 📈 Data Analysis

Using SQL queries, the dataset can be analyzed to understand:

- Book sales performance
- Customer purchasing behavior
- Inventory management
- Revenue generation

The SQL queries used for analysis are included in the repository.

---

# 🛠 Technologies Used

- PostgreSQL
- SQL
- pgAdmin
- CSV Data Import

---

# 📂 Repository Structure

```
Bookstore-SQL-Project
│
├── create_tables.sql
├── queries.sql
├── Books.csv
├── Customers.csv
├── Orders.csv
├── ER_Diagram.png
└── README.md
```

---

# 🎯 Project Purpose

This project was built to strengthen skills in:

- Relational Database Design
- SQL Query Writing
- Data Analysis using SQL
- Database Relationship Modeling

It serves as a **portfolio project for data analytics and SQL roles**.

---

# 👨‍💻 Author

**Jayant Saraswat**

If you found this project helpful, feel free to ⭐ the repository.
