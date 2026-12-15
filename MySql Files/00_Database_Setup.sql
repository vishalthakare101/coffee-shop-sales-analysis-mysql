/*==================================================
COFFEE SHOP SALES ANALYSIS (MYSQL)

FILE: 00_Database_Setup.sql
==================================================*/

CREATE DATABASE coffee_shop_sales_db;

USE coffee_shop_sales_db;

/*
Import coffee_shop_sales.csv
into coffee_shop_sales table
using MySQL Import Wizard.
*/

SELECT *
FROM coffee_shop_sales;

DESCRIBE coffee_shop_sales;
