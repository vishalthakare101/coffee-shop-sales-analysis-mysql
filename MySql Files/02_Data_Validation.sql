/*==================================================
COFFEE SHOP SALES ANALYSIS (MYSQL)

FILE: 02_Data_Validation.sql

OBJECTIVE:
Validate cleaned data before KPI analysis.
==================================================*/


/*==================================================
1. TOTAL ROW COUNT
==================================================*/

SELECT COUNT(*) AS total_records
FROM coffee_shop_sales;


/*==================================================
2. CHECK DUPLICATE TRANSACTION IDs
==================================================*/

SELECT
    transaction_id,
    COUNT(*) AS duplicate_count
FROM coffee_shop_sales
GROUP BY transaction_id
HAVING COUNT(*) > 1;


/*==================================================
3. CHECK NULL VALUES
==================================================*/

SELECT
    COUNT(*) AS null_transaction_ids
FROM coffee_shop_sales
WHERE transaction_id IS NULL;

SELECT
    COUNT(*) AS null_transaction_dates
FROM coffee_shop_sales
WHERE transaction_date IS NULL;

SELECT
    COUNT(*) AS null_transaction_times
FROM coffee_shop_sales
WHERE transaction_time IS NULL;


/*==================================================
4. VALIDATE DATE RANGE
==================================================*/

SELECT
    MIN(transaction_date) AS first_date,
    MAX(transaction_date) AS last_date
FROM coffee_shop_sales;


/*==================================================
5. VALIDATE TIME RANGE
==================================================*/

SELECT
    MIN(transaction_time) AS first_time,
    MAX(transaction_time) AS last_time
FROM coffee_shop_sales;


/*==================================================
6. CHECK NEGATIVE QUANTITIES
==================================================*/

SELECT *
FROM coffee_shop_sales
WHERE transaction_qty < 0;


/*==================================================
7. CHECK NEGATIVE PRICES
==================================================*/

SELECT *
FROM coffee_shop_sales
WHERE unit_price < 0;


/*==================================================
8. VALIDATE STORE LOCATIONS
==================================================*/

SELECT DISTINCT store_location
FROM coffee_shop_sales
ORDER BY store_location;


/*==================================================
9. VALIDATE PRODUCT CATEGORIES
==================================================*/

SELECT DISTINCT product_category
FROM coffee_shop_sales
ORDER BY product_category;


/*==================================================
10. VALIDATE PRODUCT TYPES
==================================================*/

SELECT DISTINCT product_type
FROM coffee_shop_sales
ORDER BY product_type;


/*==================================================
11. VALIDATE SALES FORMULA
==================================================*/

SELECT
    transaction_id,
    transaction_qty,
    unit_price,
    transaction_qty * unit_price AS sales
FROM coffee_shop_sales
LIMIT 20;


/*==================================================
12. MONTHLY RECORD DISTRIBUTION
==================================================*/

SELECT
    MONTH(transaction_date) AS month_number,
    COUNT(*) AS total_transactions
FROM coffee_shop_sales
GROUP BY MONTH(transaction_date)
ORDER BY month_number;


/*==================================================
DATA VALIDATION COMPLETED
==================================================*/