# ☕ Coffee Shop Sales Analysis Using MySQL

## 📌 Project Overview

This project analyzes transactional data from a coffee shop using **MySQL** to uncover sales trends, customer purchasing patterns, product performance, and store-level insights.

The goal is to transform raw sales data into meaningful business insights using SQL queries, aggregations, Common Table Expressions (CTEs), window functions, and KPI analysis techniques commonly used by Data Analysts.

---

## 🎯 Business Objectives

This project aims to answer the following business questions:

- How are sales performing month over month?
- How many orders are generated each month?
- How much product quantity is sold over time?
- Which store location generates the highest revenue?
- Which product category performs best?
- What are the top-selling products?
- Do weekdays generate more revenue than weekends?
- Which hours and days generate the highest sales?

---

## 🛠 Tools Used

- MySQL
- SQL
- MySQL Workbench

---

## 📂 Project Structure

```text
Coffee-Shop-Sales-Analysis-MySQL
│
├── 00_Database_Setup.sql
├── 01_Data_Cleaning.sql
├── 02_Data_Validation.sql
├── 03_KPI_Analysis.sql
├── 04_Calendar_Analysis.sql
├── 05_Sales_Trend_Analysis.sql
├── 06_Weekday_Weekend_Analysis.sql
├── 07_Store_Location_Analysis.sql
├── 08_Product_Category_Analysis.sql
├── 09_Top_Products_Analysis.sql
├── 10_Day_Hour_Analysis.sql
│
├── Dataset
│   └── coffee_shop_sales.csv
│
└── README.md
```

---

## 🧹 Data Cleaning

The raw dataset was cleaned and standardized before analysis.

### Cleaning Activities

- Converted transaction date into MySQL DATE format
- Converted transaction time into MySQL TIME format
- Renamed corrupted transaction_id column
- Validated transformed data

---

## ✅ Data Validation

Several validation checks were performed to ensure data quality:

- Row count verification
- Duplicate transaction detection
- NULL value validation
- Date range verification
- Time range verification
- Negative quantity checks
- Negative price checks
- Product category validation
- Store location validation

---

## 📊 KPI Analysis

### KPI 1 - Total Sales Analysis

Business Questions:

1. Calculate total sales for each month.
2. Determine month-over-month sales increase or decrease.
3. Calculate monthly sales difference.
4. Calculate month-over-month sales growth percentage.

SQL Concepts Used:

- SUM()
- LAG()
- CASE
- CTE
- Window Functions

---

### KPI 2 - Total Orders Analysis

Business Questions:

1. Calculate total orders for each month.
2. Determine monthly order increase or decrease.
3. Calculate monthly order difference.
4. Calculate order growth percentage.

SQL Concepts Used:

- COUNT()
- LAG()
- CASE
- CTE

---

### KPI 3 - Total Quantity Sold Analysis

Business Questions:

1. Calculate total quantity sold for each month.
2. Determine quantity increase or decrease.
3. Calculate quantity difference.
4. Calculate quantity growth percentage.

SQL Concepts Used:

- SUM()
- LAG()
- CASE
- CTE

---

## 📅 Calendar Analysis

Performed date-level KPI analysis including:

- Daily Total Sales
- Daily Total Orders
- Daily Quantity Sold
- KPI Formatting in K notation

Example:

```text
156728 → 156.73 K
```

---

## 📈 Sales Trend Analysis

Business Questions:

- Calculate average daily sales
- Display daily sales
- Compare daily sales against average daily sales
- Classify sales as:

```text
Above Average
Below Average
Average
```

SQL Concepts Used:

- CTE
- AVG()
- CASE
- CROSS JOIN

---

## 📆 Weekday vs Weekend Analysis

Business Questions:

- Classify transactions as Weekday or Weekend
- Calculate total sales by day type
- Determine which type generates more revenue

---

## 🏪 Store Location Analysis

Business Questions:

- Total sales by store location
- Rank store locations
- Best-performing store
- Lowest-performing store

SQL Concepts Used:

- DENSE_RANK()
- CTE
- Aggregation Functions

---

## 📦 Product Category Analysis

Business Questions:

- Total sales by category
- Rank categories
- Best-selling category
- Lowest-selling category

---

## 🏆 Top Products Analysis

Business Questions:

- Total sales by product type
- Product ranking
- Top 10 products
- Best-selling product

---

## ⏰ Day & Hour Analysis

Business Questions:

### Day Analysis

- Sales by weekday
- Highest sales day
- Lowest sales day

### Hour Analysis

- Sales by hour
- Highest sales hour
- Lowest sales hour

SQL Concepts Used:

- DAYNAME()
- WEEKDAY()
- HOUR()
- DENSE_RANK()

---

## 🧠 Key SQL Concepts Practiced

- SELECT
- WHERE
- GROUP BY
- ORDER BY
- HAVING
- CASE
- Aggregate Functions
- Date Functions
- String Functions
- Common Table Expressions (CTEs)
- Window Functions
- LAG()
- DENSE_RANK()
- Data Cleaning
- Data Validation
- Business KPI Analysis

---

## 📌 Key Business Insights

- Monthly sales trends can be tracked using MoM growth analysis.
- Product categories contribute differently to total revenue.
- Certain store locations outperform others.
- Sales vary significantly by day and hour.
- Weekdays and weekends generate different revenue patterns.
- Identifying top-performing products helps support inventory and marketing decisions.

---

## 🚀 Project Outcome

This project demonstrates how MySQL can be used to:

- Clean and validate data
- Build business KPIs
- Perform trend analysis
- Rank business entities
- Generate actionable insights

It showcases practical SQL skills used in real-world Data Analyst roles.

---

## 👨‍💻 Author

**Vishal Thakare**

Aspiring Data Analyst | SQL | Excel | Power BI | Python

Currently building end-to-end analytics projects to develop job-ready Data Analytics skills.
