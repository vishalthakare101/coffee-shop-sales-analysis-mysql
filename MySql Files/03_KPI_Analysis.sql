/*==================================================
COFFEE SHOP SALES ANALYSIS (MYSQL)

FILE: 03_KPI_Analysis.sql

OBJECTIVE:
Analyze key business KPIs:
1. Total Sales
2. Total Orders
3. Total Quantity Sold
==================================================*/


/*==================================================
KPI 1 : TOTAL SALES ANALYSIS
==================================================

Q1. Calculate the total sales for each respective month.

Q2. Determine the month-on-month increase or decrease in sales.

Q3. Calculate the difference in sales between the selected month and the previous month.

Q4. Calculate the Month-on-Month (MoM) Sales Growth Percentage.

==================================================*/


/* Q1 - Total Sales By Month */

SELECT
    MONTH(transaction_date) AS month_number,
    MONTHNAME(transaction_date) AS month_name,
    ROUND(SUM(transaction_qty * unit_price)) AS total_sales
FROM coffee_shop_sales
GROUP BY
    MONTH(transaction_date),
    MONTHNAME(transaction_date)
ORDER BY month_number;


/* Q2, Q3, Q4 - MoM Sales Analysis */

WITH sales_cte AS (
    SELECT
        MONTH(transaction_date) AS month_no,
        MONTHNAME(transaction_date) AS month_name,
        ROUND(SUM(transaction_qty * unit_price)) AS total_sales,
        LAG(
            ROUND(SUM(transaction_qty * unit_price)),1,0
        ) OVER(
            ORDER BY MONTH(transaction_date)
        ) AS prev_sales
    FROM coffee_shop_sales
    GROUP BY
        MONTH(transaction_date),
        MONTHNAME(transaction_date)
)

SELECT *,
       total_sales - prev_sales AS sales_diff,
       CASE
            WHEN total_sales > prev_sales
                THEN 'Increase'
            WHEN total_sales < prev_sales
                THEN 'Decrease'
            ELSE 'No Change'
       END AS sales_status,
       CONCAT(
           ROUND(
               ((total_sales - prev_sales) /
                NULLIF(prev_sales,0)) * 100,
               2
           ),
           ' %'
       ) AS growth_percentage
FROM sales_cte;


/*==================================================
KPI 2 : TOTAL ORDERS ANALYSIS
==================================================

Q1. Calculate the total number of orders for each respective month.

Q2. Determine the month-on-month increase or decrease in total orders.

Q3. Calculate the difference in total orders between the selected month and the previous month.

Q4. Calculate the Month-on-Month (MoM) Orders Growth Percentage.

==================================================*/


WITH month_on_month_orders_analysis AS (
    SELECT
        MONTH(transaction_date) AS month_number,
        MONTHNAME(transaction_date) AS month_name,
        COUNT(transaction_id) AS total_orders,
        LAG(
            COUNT(transaction_id),1,0
        ) OVER(
            ORDER BY MONTH(transaction_date)
        ) AS prev_month
    FROM coffee_shop_sales
    GROUP BY
        MONTH(transaction_date),
        MONTHNAME(transaction_date)
)

SELECT
    month_name,
    total_orders AS curr_month,
    prev_month,
    total_orders - prev_month AS orders_diff,
    CONCAT(
        ROUND(
            ((total_orders - prev_month) /
             NULLIF(prev_month,0)) * 100,
            2
        ),
        ' %'
    ) AS perc_growth
FROM month_on_month_orders_analysis;


/*==================================================
KPI 3 : TOTAL QUANTITY SOLD ANALYSIS
==================================================

Q1. Calculate the total quantity sold for each respective month.

Q2. Determine the month-on-month increase or decrease in quantity sold.

Q3. Calculate the difference in quantity sold between the selected month and the previous month.

Q4. Calculate the Month-on-Month (MoM) Quantity Sold Growth Percentage.

==================================================*/


WITH month_on_month_quantity_analysis AS (
    SELECT
        MONTH(transaction_date) AS month_number,
        MONTHNAME(transaction_date) AS month_name,
        SUM(transaction_qty) AS total_quantity,
        LAG(
            SUM(transaction_qty),1,0
        ) OVER(
            ORDER BY MONTH(transaction_date)
        ) AS prev_month
    FROM coffee_shop_sales
    GROUP BY
        MONTH(transaction_date),
        MONTHNAME(transaction_date)
)

SELECT
    month_name,
    total_quantity AS curr_month,
    prev_month,
    total_quantity - prev_month AS quantity_diff,
    CONCAT(
        ROUND(
            ((total_quantity - prev_month) /
             NULLIF(prev_month,0)) * 100,
            2
        ),
        ' %'
    ) AS perc_growth
FROM month_on_month_quantity_analysis;


/*==================================================
KPI ANALYSIS COMPLETED
==================================================*/