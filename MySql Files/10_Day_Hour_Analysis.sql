/*==================================================
COFFEE SHOP SALES ANALYSIS (MYSQL)

FILE: 10_Day_Hour_Analysis.sql

OBJECTIVE:
Analyze sales patterns by day of the week
and hour of the day to identify peak
business periods.

==================================================*/

/*==================================================
DAY ANALYSIS
==================================================

Q1. Calculate total sales for each day
of the week.

Answer:
Calculates total revenue generated
on each weekday.

==================================================*/

WITH week_day_sales AS (
    SELECT
        DAYNAME(transaction_date) AS day_name,
        WEEKDAY(transaction_date) AS week_day_num,
        SUM(transaction_qty * unit_price) AS total_sales
    FROM coffee_shop_sales
    GROUP BY
        WEEKDAY(transaction_date),
        DAYNAME(transaction_date)
)

SELECT
    day_name AS week_day_name,
    ROUND(total_sales) AS total_sales
FROM week_day_sales;

/*==================================================
Q2. Identify the day generating
the highest sales.

Answer:
Returns the weekday generating
the highest total sales.

==================================================*/

WITH week_day_sales AS (
    SELECT
        DAYNAME(transaction_date) AS day_name,
        WEEKDAY(transaction_date) AS week_day_num,
        SUM(transaction_qty * unit_price) AS total_sales,

        DENSE_RANK() OVER(
            ORDER BY
            SUM(transaction_qty * unit_price) DESC
        ) AS high_weekly_rank

    FROM coffee_shop_sales
    GROUP BY
        WEEKDAY(transaction_date),
        DAYNAME(transaction_date)
)

SELECT
    day_name AS week_day_name,
    ROUND(total_sales) AS total_sales,
    high_weekly_rank
FROM week_day_sales
WHERE high_weekly_rank = 1;

/*==================================================
Q3. Identify the day generating
the lowest sales.

Answer:
Returns the weekday generating
the lowest total sales.

==================================================*/

WITH week_day_sales AS (
    SELECT
        DAYNAME(transaction_date) AS day_name,
        WEEKDAY(transaction_date) AS week_day_num,
        SUM(transaction_qty * unit_price) AS total_sales,

        DENSE_RANK() OVER(
            ORDER BY
            SUM(transaction_qty * unit_price)
        ) AS low_weekly_rank

    FROM coffee_shop_sales
    GROUP BY
        WEEKDAY(transaction_date),
        DAYNAME(transaction_date)
)

SELECT
    day_name AS week_day_name,
    ROUND(total_sales) AS total_sales,
    low_weekly_rank
FROM week_day_sales
WHERE low_weekly_rank = 1;

/*==================================================
HOUR ANALYSIS
==================================================

Q4. Calculate total sales for each hour
of the day.

Answer:
Calculates revenue generated
during each hour.

==================================================*/

SELECT
    HOUR(transaction_time) AS hours,
    ROUND(SUM(transaction_qty * unit_price)) AS total_sales
FROM coffee_shop_sales
GROUP BY HOUR(transaction_time);

/*==================================================
Q5. Rank hours from highest sales
to lowest sales.

Answer:
Ranks business hours according
to total revenue generated.

==================================================*/

SELECT
    HOUR(transaction_time) AS hours,
    SUM(transaction_qty * unit_price) AS total_sales,

    DENSE_RANK() OVER(
        ORDER BY
        SUM(transaction_qty * unit_price) DESC
    ) AS hourly_sales_rank

FROM coffee_shop_sales
GROUP BY HOUR(transaction_time);

/*==================================================
Q6. Identify the hour generating
the highest sales.

Answer:
Returns the hour that generated
the highest revenue.

==================================================*/

WITH hourly_sales AS (
    SELECT
        HOUR(transaction_time) AS hours,
        SUM(transaction_qty * unit_price) AS total_sales,

        DENSE_RANK() OVER(
            ORDER BY
            SUM(transaction_qty * unit_price) DESC
        ) AS high_hourly_sales_rank

    FROM coffee_shop_sales
    GROUP BY HOUR(transaction_time)
)

SELECT
    hours,
    ROUND(total_sales) AS total_sales,
    high_hourly_sales_rank
FROM hourly_sales
WHERE high_hourly_sales_rank = 1;

/*==================================================
Q7. Identify the hour generating
the lowest sales.

Answer:
Returns the hour that generated
the lowest revenue.

==================================================*/

WITH hourly_sales AS (
    SELECT
        HOUR(transaction_time) AS hours,
        SUM(transaction_qty * unit_price) AS total_sales,

        DENSE_RANK() OVER(
            ORDER BY
            SUM(transaction_qty * unit_price)
        ) AS low_hourly_sales_rank

    FROM coffee_shop_sales
    GROUP BY HOUR(transaction_time)
)

SELECT
    hours,
    ROUND(total_sales) AS total_sales,
    low_hourly_sales_rank
FROM hourly_sales
WHERE low_hourly_sales_rank = 1;

/*==================================================
DAY & HOUR ANALYSIS COMPLETED

PROJECT STATUS : COMPLETED ✅

FILES CREATED:
00_Database_Setup.sql
01_Data_Cleaning.sql
02_Data_Validation.sql
03_KPI_Analysis.sql
04_Calendar_Analysis.sql
05_Sales_Trend_Analysis.sql
06_Weekday_Weekend_Analysis.sql
07_Store_Location_Analysis.sql
08_Product_Category_Analysis.sql
09_Top_Products_Analysis.sql
10_Day_Hour_Analysis.sql

==================================================*/


