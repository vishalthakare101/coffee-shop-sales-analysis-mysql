# ☕ Coffee Shop Sales Analysis Using MySQL

## 📌 Project Overview

This project demonstrates end-to-end sales analysis using MySQL. The analysis focuses on business KPIs, sales trends, store performance, product performance, customer purchasing behavior, and operational insights.

The objective is to apply SQL techniques such as Aggregations, Common Table Expressions (CTEs), Window Functions, Ranking Functions, Date Functions, and KPI calculations to solve real-world business problems commonly encountered in Data Analyst roles.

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
├── MYSQL Files
│   ├── 00_Database_Setup.sql
│   ├── 01_Data_Cleaning.sql
│   ├── 02_Data_Validation.sql
│   ├── 03_KPI_Analysis.sql
│   ├── 04_Calendar_Analysis.sql
│   ├── 05_Sales_Trend_Analysis.sql
│   ├── 06_Weekday_Weekend_Analysis.sql
│   ├── 07_Store_Location_Analysis.sql
│   ├── 08_Product_Category_Analysis.sql
│   ├── 09_Top_Products_Analysis.sql
│   └── 10_Day_Hour_Analysis.sql
│
├── Screenshots
│   ├── 01_KPI_1_Sales_Growth_Analysis.png
│   ├── 02_KPI_2_Orders_Growth_Analysis.png
│   ├── 03_KPI_3_Quantity_Growth_Analysis.png
│   ├── 04_Sales_Trend_Analysis.png
│   ├── 05_Store_Location_Ranking.png
│   ├── 06_Product_Category_Analysis.png
│   ├── 07_Top_Products_Analysis.png
│   └── 08_Day_Hour_Analysis.png
│
└── README.md
```

---

## 📸 Query Output Screenshots

The project includes output screenshots from major analyses:

- KPI 1 - Sales Growth Analysis
- KPI 2 - Orders Growth Analysis
- KPI 3 - Quantity Growth Analysis
- Sales Trend Analysis
- Store Location Analysis
- Product Category Analysis
- Top Products Analysis
- Day & Hour Analysis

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

Example:

```text
156728 → 156.73 K
```

---

## 📈 Sales Trend Analysis

### Business Questions

- Calculate Average Daily Sales
- Display Daily Sales
- Compare Daily Sales against Average Daily Sales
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

## 📌 Key Business Insights

- Sales increased from **81,678** in January to **166,486** in June.
- May recorded the highest month-over-month sales growth at **31.77%**.
- Total orders increased from **17,314** in January to **35,352** in June.
- Total quantity sold increased from **24,870** units in January to **50,942** units in June.
- Hell's Kitchen was the highest-performing store location with total sales of **236,511**.
- Coffee was the highest-performing product category with total sales of **269,952**.
- Barista Espresso was the best-selling product with total sales of **91,406**.
- Monday generated the highest revenue among all weekdays.
- Coffee and Tea together contributed the majority of category revenue.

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
