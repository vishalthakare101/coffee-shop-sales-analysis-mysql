📁 08_Product_Category_Analysis.sql
/*==================================================
COFFEE SHOP SALES ANALYSIS (MYSQL)

FILE: 08_Product_Category_Analysis.sql

OBJECTIVE:
Analyze sales performance across
different product categories.

==================================================*/

/*==================================================
Q1. Calculate total sales for each
product category.

Answer:
Calculates total revenue generated
by each product category.

==================================================*/

SELECT
    product_category,
    ROUND(SUM(transaction_qty * unit_price)) AS total_sales
FROM coffee_shop_sales
GROUP BY product_category;

/*==================================================
Q2. Rank product categories from
highest sales to lowest sales.

Answer:
Ranks product categories based on
their total sales performance.

==================================================*/

WITH rank_sales AS (
    SELECT
        product_category,
        SUM(transaction_qty * unit_price) AS total_sales
    FROM coffee_shop_sales
    GROUP BY product_category
)

SELECT
    product_category,
    ROUND(total_sales) AS total_sales,
    DENSE_RANK() OVER(
        ORDER BY total_sales DESC
    ) AS rank_highest
FROM rank_sales;

/*==================================================
Q3. Identify the best-performing
product category.

Answer:
Returns the product category
generating the highest sales.

==================================================*/

WITH rank_sales AS (
    SELECT
        product_category,
        SUM(transaction_qty * unit_price) AS total_sales,
        DENSE_RANK() OVER(
            ORDER BY SUM(transaction_qty * unit_price) DESC
        ) AS rank_highest
    FROM coffee_shop_sales
    GROUP BY product_category
)

SELECT
    product_category,
    ROUND(total_sales) AS total_sales,
    rank_highest
FROM rank_sales
WHERE rank_highest = 1;
/*==================================================
Q4. Identify the lowest-performing
product category.

Answer:
Returns the product category
generating the lowest sales.

==================================================*/

WITH rank_sales AS (
    SELECT
        product_category,
        SUM(transaction_qty * unit_price) AS total_sales,
        DENSE_RANK() OVER(
            ORDER BY SUM(transaction_qty * unit_price)
        ) AS rank_lowest
    FROM coffee_shop_sales
    GROUP BY product_category
)

SELECT
    product_category,
    ROUND(total_sales) AS total_sales,
    rank_lowest
FROM rank_sales
WHERE rank_lowest = 1;

/*==================================================
PRODUCT CATEGORY ANALYSIS COMPLETED
==================================================*/
