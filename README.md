# MediSales IQ
### Healthcare E-commerce Sales Intelligence Using MySQL

**MediSales IQ** is an advanced SQL-based data analysis project focused on exploring healthcare e-commerce sales data. The project uses MySQL to analyze sales performance, customer behavior, regional order distribution, express delivery efficiency, and product category trends.

The goal is to transform raw business data into meaningful insights that can support data-driven business decisions.

---

## 1. Project Overview

This project analyzes a simulated healthcare e-commerce dataset inspired by an online pharmacy business.

Using SQL queries, the project explores important business metrics and operational performance across multiple business dimensions.

**Project Name:** MediSales IQ  
**Domain:** Healthcare E-commerce  
**Database:** MySQL  
**SQL Version:** MySQL 8.0+  
**Dataset Period:** January 2025 – October 2026  
**Project Level:** Advanced  

## 2. Project Objectives

- Analyze overall sales performance and revenue.
- Calculate total orders, delivered orders, and Average Order Value (AOV).
- Identify the top-performing cities based on order volume.
- Calculate city-wise contribution to total orders.
- Evaluate express delivery performance.
- Identify express orders delivered after 60 minutes.
- Compare Fever & Cold category sales across 2025 and 2026.
- Calculate Year-over-Year (YoY) sales growth by region.
- Understand customer purchasing patterns and product performance.

## 3. Dataset Description

The project contains nine relational tables with interconnected business information.

| Table Name | Description |
|---|---|
| `cities` | City, state, region, and express delivery availability |
| `customers` | Customer details, age group, gender, signup date, and acquisition channel |
| `orders` | Order date, delivery type, order status, payment mode, and order value |
| `order_items` | Product-level order details, quantity, price, and item status |
| `products` | Product name, category, brand type, MRP, and selling price |
| `lab_tests` | Laboratory test information, category, and pricing |
| `phlebotomists` | Phlebotomist information and assigned city |
| `lab_bookings` | Lab booking details, collection status, and booking amount |
| `consultations` | Online consultation details, specialty, mode, fee, and status |

### Dataset Relationships

- Cities → Customers
- Cities → Phlebotomists
- Customers → Orders
- Orders → Order Items
- Products → Order Items
- Customers → Lab Bookings
- Lab Tests → Lab Bookings
- Phlebotomists → Lab Bookings
- Customers → Consultations

## 4. Business Questions & SQL Analysis

### Task 1: Sales Performance Analysis
- Calculate total orders.
- Calculate delivered orders.
- Calculate total delivered revenue.
- Calculate Average Order Value (AOV).
- Analyze October 2026 sales performance.

### Task 2: City-wise Sales Analysis
- Identify the top 10 cities by total order volume.
- Calculate each city's percentage contribution to total orders.
- Compare sales performance across different cities.

### Task 3: Express Delivery Performance
- Calculate delivery time using `TIMESTAMPDIFF()`.
- Identify express orders delivered after 60 minutes.
- Calculate the percentage of delayed express orders for each city.
- Compare delivery efficiency across cities.

### Task 4: Year-over-Year Sales Growth
- Analyze Fever & Cold category sales.
- Compare September–October 2025 sales with September–October 2026 sales.
- Calculate regional sales growth.
- Identify regions with positive or negative sales performance.

## 5. SQL Concepts & Techniques Used

This project demonstrates practical applications of advanced SQL concepts:

- SELECT, WHERE, ORDER BY, GROUP BY
- Aggregate Functions: SUM(), COUNT(), AVG(), MIN(), MAX()
- Joins: INNER JOIN and multiple-table joins
- Common Table Expressions (CTEs)
- Subqueries
- CASE Statements
- Window Functions
- Percentage Calculations
- Date and Time Functions
- TIMESTAMPDIFF()
- YEAR() and MONTH()
- ROUND() and CONCAT()
- Conditional Aggregation
- Year-over-Year (YoY) Analysis

## 6. Key Business Metrics

| Metric | Description |
|---|---|
| Total Orders | Total number of recorded orders |
| Delivered Orders | Orders with Delivered status |
| Revenue | Total value of delivered orders |
| AOV | Delivered revenue divided by delivered orders |
| City Order Share | Percentage contribution of a city to total orders |
| Delivery Time | Difference between order and delivery timestamps |
| Delayed Delivery % | Percentage of express orders taking more than 60 minutes |
| YoY Growth | Percentage change in sales between two comparable periods |

## 7. Tools & Technologies

- **MySQL 8.0+:** Database management and SQL analysis.
- **MySQL Workbench:** Database creation, query execution, and result inspection.
- **GitHub:** Project documentation and version control.

## 8. Repository Structure

```text
MediSalesIQ/
│
├── Heakth Care Analysis/
│   ├── dataset.sql
│   └── query.sql
│
└── README.md
```

## 9. How to Run This Project

**Step 1:** Clone the repository.

```bash
git clone https://github.com/anishujama/Sales-analysis.git
```

**Step 2:** Open MySQL Workbench.

**Step 3:** Import and execute `tata1mg_db.sql` to create the database and populate the tables.

**Step 4:** Select the database.

```sql
USE dataset;
```

**Step 5:** Open `query.sql` and execute the analysis queries.

**Step 6:** Review the query results and interpret the business insights.

> Note: The database script contains `DROP DATABASE IF EXISTS tata1mg_db`. Back up any existing database with this name before running the script.

## 10. Business Value

This project demonstrates how SQL can be used to solve practical business problems in healthcare e-commerce.

The analysis can help businesses:

- Monitor sales and revenue performance.
- Identify high-performing geographical markets.
- Evaluate delivery efficiency.
- Understand product category performance.
- Measure regional sales growth.
- Support operational and strategic decision-making.

## 11. Dataset Disclaimer

The dataset is simulated for educational and analytical purposes. It is not official Tata 1mg data and this project is not affiliated with or endorsed by Tata 1mg.

## 12. Author

**Anishujama Khan**

B.Tech Computer Science Engineering

GitHub: https://github.com/anishujama

---

⭐ If you find this project useful, consider giving the repository a star!

**MediSales IQ — Turning Healthcare Sales Data into Business Insights.**
