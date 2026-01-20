CREATE DATABASE retail_analysis;
USE retail_analysis;
CREATE TABLE retail_sales (
    transaction_id INT,
    sale_date DATE,
    customer_id INT,
    gender VARCHAR(10),
    age INT,
    category VARCHAR(50),
    quantity INT,
    price_per_unit DECIMAL(10,2),
    total_amount DECIMAL(10,2)
);
SELECT * FROM retail_sales
LIMIT 10;
SELECT COUNT(*) FROM retail_sales;
SELECT DATABASE();
LOAD DATA LOCAL INFILE 'FULL_PATH_TO_CSV/retail_sales.csv'
INTO TABLE retail_sales
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;
DROP TABLE retail_sales;
SELECT COUNT(*) FROM retail_sales;
DROP TABLE retail_sales;
SELECT COUNT(*) FROM retail_sales;
SELECT * FROM retail_sales
LIMIT 10;
DESCRIBE retail_sales;
SELECT 
    SUM(total_amount) AS total_revenue
FROM retail_sales;
DESCRIBE retail_sales;
ALTER TABLE retail_sales CHANGE `Transaction ID` transaction_id INT;
ALTER TABLE retail_sales CHANGE `Date` sale_date TEXT;
ALTER TABLE retail_sales CHANGE `Customer ID` customer_id TEXT;
ALTER TABLE retail_sales CHANGE `Product Category` product_category TEXT;
ALTER TABLE retail_sales CHANGE `Price per Unit` price_per_unit INT;
ALTER TABLE retail_sales CHANGE `Total Amount` total_amount INT;
DESCRIBE retail_sales;
SELECT COUNT(transaction_id) AS total_transactions
FROM retail_sales;
SELECT COUNT(transaction_id) AS total_transactions
FROM retail_sales;
SELECT ROUND(AVG(total_amount), 2) AS avg_order_value
FROM retail_sales;
SELECT 
    product_category,
    SUM(total_amount) AS category_revenue
FROM retail_sales
GROUP BY product_category
ORDER BY category_revenue DESC;
SELECT sale_date FROM retail_sales LIMIT 5;
ALTER TABLE retail_sales
MODIFY sale_date DATE;
SELECT 
    DATE_FORMAT(sale_date, '%Y-%m') AS month,
    SUM(total_amount) AS monthly_sales
FROM retail_sales
GROUP BY month
ORDER BY month;

/* =====================================================
   Retail Sales Analysis – SQL Queries
   Database: retail_analysis
   Author: Pranav Varade
   ===================================================== */

-- ===============================
-- SANITY CHECK
-- ===============================
SELECT COUNT(*) AS total_rows
FROM retail_sales;

SELECT * 
FROM retail_sales
LIMIT 10;

-- ===============================
-- CORE BUSINESS KPIs
-- ===============================

-- Total Revenue
SELECT 
    SUM(total_amount) AS total_revenue
FROM retail_sales;

-- Total Transactions
SELECT 
    COUNT(transaction_id) AS total_transactions
FROM retail_sales;

-- Average Order Value (AOV)
SELECT 
    ROUND(AVG(total_amount), 2) AS avg_order_value
FROM retail_sales;

-- ===============================
-- CATEGORY ANALYSIS
-- ===============================

-- Revenue by Product Category
SELECT 
    product_category,
    SUM(total_amount) AS category_revenue
FROM retail_sales
GROUP BY product_category
ORDER BY category_revenue DESC;

-- Quantity Sold by Category
SELECT 
    product_category,
    SUM(quantity) AS total_units_sold
FROM retail_sales
GROUP BY product_category
ORDER BY total_units_sold DESC;

-- ===============================
-- CUSTOMER INSIGHTS
-- ===============================

-- Revenue by Gender
SELECT 
    gender,
    SUM(total_amount) AS gender_revenue
FROM retail_sales
GROUP BY gender;

-- Top 5 High-Value Customers
SELECT 
    customer_id,
    SUM(total_amount) AS total_spent
FROM retail_sales
GROUP BY customer_id
ORDER BY total_spent DESC
LIMIT 5;

-- ===============================
-- TIME-BASED ANALYSIS
-- ===============================

-- Monthly Sales Trend
SELECT 
    DATE_FORMAT(sale_date, '%Y-%m') AS month,
    SUM(total_amount) AS monthly_sales
FROM retail_sales
GROUP BY month
ORDER BY month;

-- ===============================
-- ADVANCED / BONUS QUERIES
-- ===============================

-- Transactions Above Average Order Value
SELECT *
FROM retail_sales
WHERE total_amount >
    (SELECT AVG(total_amount) FROM retail_sales);













