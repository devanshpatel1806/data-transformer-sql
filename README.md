# 📊 Data Transformer – SQL Project

*A practical SQL project using MySQL to manage, transform and analyse business data.*

---

## 📌 About the Project

Data Transformer is a SQL-based project developed to practise database management and data analysis using MySQL.

The project focuses on three main areas: customer information, order details and employee records. These datasets are stored in separate tables and connected using common identifiers wherever required.

Different SQL queries are used to retrieve records, combine information from multiple tables, perform calculations, manipulate text and dates, and generate useful results.

This project helped me understand how SQL concepts can be applied to real-world business data.

## 🎯 Project Objectives

The main objectives of this project are:

- To understand database creation and table management.
- To store and organize customer, order and employee information.
- To retrieve data using different types of SQL joins.
- To use subqueries for finding specific records.
- To perform calculations using SQL functions.
- To work with date and string manipulation functions.
- To understand window functions and ranking operations.
- To apply conditional logic using CASE statements.
- To improve practical SQL query-writing skills.

## 🗂️ Database Overview

The project uses a database named `data_transformer`, which contains three tables.

### 1. Customers Table

This table stores customer-related information.

| Column | Description |
|---|---|
| customer_id | Unique ID of each customer |
| first_name | Customer's first name |
| last_name | Customer's last name |
| email | Customer's email address |
| registration_date | Date of customer registration |

### 2. Orders Table

This table contains information about customer orders. It is connected to the customers table through `customer_id`.

| Column | Description |
|---|---|
| order_id | Unique order ID |
| customer_id | ID of the customer |
| order_date | Date when the order was placed |
| total_amount | Total amount of the order |

### 3. Employees Table

This table stores employee information, including department and salary details.

| Column | Description |
|---|---|
| employee_id | Unique employee ID |
| first_name | Employee's first name |
| last_name | Employee's last name |
| department | Employee's department |
| salary | Employee's salary |
| joining_date | Employee's joining date |

## 📚 SQL Concepts and Tasks

A total of 17 SQL tasks are performed in this project.

| No. | Concept | Description |
|---|---|---|
| 1 | INNER JOIN | Combines matching customer and order records. |
| 2 | LEFT JOIN | Displays all customers with their matching orders. |
| 3 | RIGHT JOIN | Displays all orders with their customer details. |
| 4 | FULL OUTER JOIN | Combines records using LEFT JOIN, RIGHT JOIN and UNION. |
| 5 | Subquery | Finds orders above the average order amount. |
| 6 | Subquery | Finds employees earning above the average salary. |
| 7 | YEAR() and MONTH() | Extracts year and month from order dates. |
| 8 | DATEDIFF() | Calculates the difference between two dates. |
| 9 | DATE_FORMAT() | Displays dates in a specified format. |
| 10 | CONCAT() | Combines first and last names. |
| 11 | REPLACE() | Replaces selected text values. |
| 12 | UPPER() and LOWER() | Converts text into uppercase and lowercase. |
| 13 | TRIM() | Removes unnecessary spaces from text. |
| 14 | Running Total | Calculates cumulative order amounts. |
| 15 | RANK() | Ranks orders based on their total amount. |
| 16 | CASE Statement | Assigns discounts based on order amounts. |
| 17 | CASE Statement | Classifies employees according to salary. |

## ⚙️ Tools and Technologies

- **MySQL:** Used to create the database, tables and execute SQL queries.
- **MySQL Workbench:** Used to write, execute and check SQL query results.

## 📁 Project Structure

```text
data-transformer-sql/
│
├── data_transformer.sql
│
├── screenshots/
│   ├── 01_customers.png
│   ├── 02_orders.png
│   ├── 03_employees.png
│   └── ...
│
└── README.md
```
## Screenshots

The following screenshots show the execution of important SQL queries and their outputs in MySQL Workbench. They provide a visual overview of the tables, inserted records, joins, subqueries, date functions, and other SQL operations performed in this project.

### 1. Database Tables

Displays all three tables created in the database: `customers`, `employees`, and `orders`.

![All Tables](screenshots/all_tables.png)

### 2. Table Data

Shows the records inserted into the database tables, including customer details, employee information, and order records.

![Table Data](screenshots/table_data.png)

### 3. Inner Join

Demonstrates the INNER JOIN operation to retrieve matching records from the customers and orders tables using `customer_id`.

![Inner Join](screenshots/inner_join.png)

### 4. Left Join

Shows how LEFT JOIN retrieves all records from the customers table along with matching order details.

![Left Join](screenshots/left_join.png)

### 5. Right Join

Demonstrates the RIGHT JOIN operation to retrieve all records from the orders table along with matching customer details.

![Right Join](screenshots/right_join.png)

### 6. Subqueries

Displays subquery operations to identify customers with above-average order amounts and employees earning above the average salary.

![Subqueries](screenshots/subqueries.png)

### 7. Date and String Functions

Demonstrates SQL date and string functions, including extracting year and month, calculating date differences, formatting dates, and manipulating text values.

![Date and String Functions](screenshots/date_string_functions.png)

### 8. Window Functions and CASE

Shows the use of window functions such as running totals and ranking, along with CASE statements to categorise order amounts.

![Window Functions and CASE](screenshots/window_case_functions.png)

## 📈 Key Learning Outcomes

While completing this project, I gained practical experience in:

- Creating databases and managing multiple tables.
- Understanding primary keys and foreign key relationships.
- Combining information from related tables.
- Writing queries using different JOIN operations.
- Using subqueries and aggregate functions.
- Working with date and string functions.
- Performing calculations using window functions.
- Applying conditions to categorize and analyse records.
- Understanding how SQL helps organize and retrieve business information.

## 📝 Conclusion

The Data Transformer project helped me strengthen my practical knowledge of SQL and database management.

By working with customer, order and employee data, I was able to practise different SQL operations and understand how information can be retrieved and analysed from multiple tables.

Working on joins, subqueries, date functions, string functions, window functions and CASE statements improved my ability to write and understand SQL queries.

Overall, this project gave me a better understanding of how SQL is used to handle structured data and perform basic business analysis. It also helped me build confidence in using MySQL Workbench and applying SQL concepts through practical tasks.


⭐ *Created as part of my practical learning in SQL and data analytics.*
