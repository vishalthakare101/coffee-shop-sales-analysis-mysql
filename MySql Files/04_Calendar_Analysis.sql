/*==================================================
COFFEE SHOP SALES ANALYSIS (MYSQL)

FILE: 04_Calendar_Analysis.sql

OBJECTIVE:
Perform date-wise KPI analysis and
display metrics in dashboard-friendly format.

==================================================*/


/*==================================================
Q1. Calculate Total Sales,
Total Quantity Sold,
and Total Orders for a selected date.

Answer:
Returns key business KPIs for a
specific transaction date.

==================================================*/

SELECT
    SUM(transaction_qty) AS total_quantity,
    COUNT(transaction_id) AS total_orders,
    ROUND(SUM(transaction_qty * unit_price)) AS total_sales
FROM coffee_shop_sales
WHERE transaction_date = '2023-01-05';



/*==================================================
Q1.1 Calculate Total Sales,
Total Quantity Sold,
and Total Orders for all dates.

Answer:
Returns daily KPI metrics for every
available transaction date.

==================================================*/

SELECT
    transaction_date,
    SUM(transaction_qty) AS total_quantity,
    COUNT(transaction_id) AS total_orders,
    ROUND(SUM(transaction_qty * unit_price)) AS total_sales
FROM coffee_shop_sales
GROUP BY transaction_date
ORDER BY transaction_date;



/*==================================================
Q2. Display Total Sales,
Total Quantity Sold,
and Total Orders in K format
for a selected date.

Answer:
Converts KPI values into a compact
dashboard-friendly format.

Example:
156728 → 156.73 K

==================================================*/

SELECT
    CONCAT(
        ROUND(SUM(transaction_qty)/1000,2),
        ' K'
    ) AS total_quantity,

    CONCAT(
        ROUND(COUNT(transaction_id)/1000,2),
        ' K'
    ) AS total_orders,

    CONCAT(
        ROUND(SUM(transaction_qty * unit_price)/1000,2),
        ' K'
    ) AS total_sales
FROM coffee_shop_sales
WHERE transaction_date = '2023-01-05';



/*==================================================
Q2.1 Display Total Sales,
Total Quantity Sold,
and Total Orders in K format
for all dates.

Answer:
Returns daily KPI metrics in
dashboard-friendly K format.

==================================================*/

SELECT
    transaction_date,

    CONCAT(
        ROUND(SUM(transaction_qty)/1000,2),
        ' K'
    ) AS total_quantity,

    CONCAT(
        ROUND(COUNT(transaction_id)/1000,2),
        ' K'
    ) AS total_orders,

    CONCAT(
        ROUND(SUM(transaction_qty * unit_price)/1000,2),
        ' K'
    ) AS total_sales

FROM coffee_shop_sales
GROUP BY transaction_date
ORDER BY transaction_date;


/*==================================================
CALENDAR ANALYSIS COMPLETED
==================================================*/