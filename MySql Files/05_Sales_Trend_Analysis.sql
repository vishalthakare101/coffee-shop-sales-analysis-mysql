
/*==================================================
COFFEE SHOP SALES ANALYSIS (MYSQL)

FILE: 05_Sales_Trend_Analysis.sql

OBJECTIVE:
Analyze daily sales trends and compare
daily performance against average sales.

==================================================*/

/*==================================================
Q1. Calculate the average daily sales
for a selected month.

Answer:
Calculates the average of daily sales
for the selected month.

==================================================*/

WITH daily_sales AS (
    SELECT
        transaction_date,
        SUM(transaction_qty * unit_price) AS total_sales
    FROM coffee_shop_sales
    WHERE MONTH(transaction_date) = 3
    GROUP BY transaction_date
)

SELECT
    ROUND(AVG(total_sales),2) AS avg_daily_sales
FROM daily_sales;

/*==================================================
Q2. Display daily sales
for the selected month.

Answer:
Returns sales generated on each day
of the selected month.

==================================================*/

SELECT
    transaction_date,
    MONTHNAME(transaction_date) AS month_name,
    SUM(transaction_qty * unit_price) AS total_sales
FROM coffee_shop_sales
WHERE MONTHNAME(transaction_date) = 'March'
GROUP BY
    transaction_date,
    MONTHNAME(transaction_date);

/*==================================================
Q3. Compare daily sales with average sales
and classify each day as:

- Above Average
- Below Average
- Average

Answer:
Calculates daily sales, computes average
daily sales, and compares each day against
the average.

==================================================*/

WITH daily_sales AS (
    SELECT
        transaction_date,
        SUM(transaction_qty * unit_price) AS total_sales
    FROM coffee_shop_sales
    GROUP BY transaction_date
),

average_sales AS (
    SELECT
        AVG(total_sales) AS avg_daily_sales
    FROM daily_sales
)

SELECT
    d.transaction_date,
    d.total_sales,
    a.avg_daily_sales,

    CASE
        WHEN d.total_sales > a.avg_daily_sales
            THEN 'Above Average'
        WHEN d.total_sales < a.avg_daily_sales
            THEN 'Below Average'
        ELSE 'Average'
    END AS sales_status

FROM daily_sales d
CROSS JOIN average_sales a;

/*==================================================
SALES TREND ANALYSIS COMPLETED
==================================================*/


