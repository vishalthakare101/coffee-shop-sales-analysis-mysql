/*==================================================
COFFEE SHOP SALES ANALYSIS (MYSQL)

FILE: 01_Data_Cleaning.sql

OBJECTIVE:
Clean and standardize raw data before analysis.
==================================================*/


/*==================================================
STEP 1 : INSPECT RAW DATA
==================================================*/

SELECT *
FROM coffee_shop_sales;

DESCRIBE coffee_shop_sales;


/*==================================================
STEP 2 : CONVERT TRANSACTION DATE
==================================================*/

UPDATE coffee_shop_sales
SET transaction_date = STR_TO_DATE(transaction_date,'%d-%m-%Y');

ALTER TABLE coffee_shop_sales
MODIFY COLUMN transaction_date DATE;


/*==================================================
STEP 3 : CONVERT TRANSACTION TIME
==================================================*/

UPDATE coffee_shop_sales
SET transaction_time = STR_TO_DATE(transaction_time,'%H:%i:%s');

ALTER TABLE coffee_shop_sales
MODIFY COLUMN transaction_time TIME;


/*==================================================
STEP 4 : RENAME INCORRECT COLUMN NAME
==================================================*/

ALTER TABLE coffee_shop_sales
CHANGE COLUMN `ï»¿transaction_id`
transaction_id INT;


/*==================================================
STEP 5 : VERIFY CLEANED DATA
==================================================*/

DESCRIBE coffee_shop_sales;

SELECT *
FROM coffee_shop_sales;


/*==================================================
DATA CLEANING COMPLETED
==================================================*/