# ☕ Coffee Shop Sales Analysis Using MySQL

## 📌 Project Overview

This project demonstrates end-to-end sales analysis using MySQL. The analysis focuses on business KPIs, sales trends, store performance, product performance, customer purchasing behavior, and operational insights.

The objective is to apply SQL techniques such as aggregations, Common Table Expressions (CTEs), window functions, ranking functions, date functions, and KPI calculations to solve real-world business problems commonly encountered in Data Analyst roles.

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
- Which days and hours generate the highest sales?

---

## 🛠 Tools Used

- MySQL
- SQL
- MySQL Workbench

---

## 📂 Project Structure

```text
coffee-shop-sales-analysis-mysql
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
└── README.md
```

---

## 🧹 Data Cleaning

The raw data was cleaned and standardized before analysis.

### Cleaning Activities

- Converted transaction dates into MySQL DATE format
- Converted transaction times into MySQL TIME format
- Fixed corrupted column names
- Verified transformed data

---

## ✅ Data Validation

Several validation checks were performed to ensure data quality and consistency.

### Validation Activities

- Row count verification
- Duplicate transaction detection
- NULL value validation
- Date range verification
- Time range verification
- Negative quantity checks
- Negative unit price checks
- Product category validation
- Store location validation

---

## 📊 KPI Analysis

### KPI 1: Total Sales Analysis

**Business Questions**

1. Calculate total sales for each month.
2. Determine month-over-month sales increase or decrease.
3. Calculate monthly sales difference.
4. Calculate month-over-month sales growth percentage.

**SQL Concepts Used**

- SUM()
- LAG()
- CASE
- CTE
- Window Functions

---

### KPI 2: Total Orders Analysis

**Business Questions**

1. Calculate total orders for each month.
2. Determine monthly order increase or decrease.
3. Calculate monthly order difference.
4. Calculate order growth percentage.

**SQL Concepts Used**

- COUNT()
- LAG()
- CASE
- CTE

---

### KPI 3: Total Quantity Sold Analysis

**Business Questions**

1. Calculate total quantity sold for each month.
2. Determine quantity increase or decrease.
3. Calculate quantity difference.
4. Calculate quantity growth percentage.

**SQL Concepts Used**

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
- KPI Formatting in K Notation

**Example**

```text
156728 → 156.73 K
```

---

## 📈 Sales Trend Analysis

### Business Questions

- Calculate average daily sales
- Display daily sales
- Compare daily sales against average daily sales
- Classify sales performance as:
  - Above Average
  - Below Average
  - Average

### SQL Concepts Used

- CTE
- AVG()
- CASE
- CROSS JOIN

---

## 📆 Weekday vs Weekend Analysis

### Business Questions

- Classify transactions as Weekday or Weekend
- Calculate total sales by day type
- Determine which type generates more revenue

---

## 🏪 Store Location Analysis

### Business Questions

- Total sales by store location
- Rank store locations
- Best-performing store location
- Lowest-performing store location

### SQL Concepts Used

- DENSE_RANK()
- CTE
- Aggregation Functions

---

## 📦 Product Category Analysis

### Business Questions

- Total sales by category
- Rank product categories
- Best-performing category
- Lowest-performing category

---

## 🏆 Top Products Analysis

### Business Questions

- Total sales by product type
- Rank product types
- Top 10 performing products
- Best-selling product

---

## ⏰ Day & Hour Analysis

### Day Analysis

- Sales by day of the week
- Highest sales day
- Lowest sales day

### Hour Analysis

- Sales by hour of the day
- Highest sales hour
- Lowest sales hour

### SQL Concepts Used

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
- Window Functions
- Common Table Expressions (CTEs)
- LAG()
- DENSE_RANK()
- Data Cleaning
- Data Validation
- KPI Analysis
- Business Analytics

---

## 💼 Skills Demonstrated

- Data Cleaning
- Data Validation
- Business KPI Analysis
- Sales Trend Analysis
- Store Performance Analysis
- Product Performance Analysis
- Time-Series Analysis
- Window Functions
- Analytical Problem Solving

---

## 🚀 Project Outcome

This project demonstrates practical SQL skills used in real-world Data Analyst roles, including:

- Cleaning and validating transactional data
- Building business KPIs
- Performing trend analysis
- Ranking business entities
- Generating actionable business insights
- Applying advanced SQL techniques to solve business problems

---

## 👨‍💻 Author

**Vishal Thakare**

Aspiring Data Analyst

**Skills:** SQL | Excel | Power BI | Python

Currently building end-to-end analytics projects to develop job-ready Data Analytics skills.
