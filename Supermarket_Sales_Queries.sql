create database supermarket_db;
use supermarket_db;

CREATE TABLE supermarket_sales (
    invoice_id VARCHAR(30),
    branch VARCHAR(10),
    city VARCHAR(50),
    customer_type VARCHAR(30),
    gender VARCHAR(10),
    product_line VARCHAR(100),
    unit_price DECIMAL(10,2),
    quantity INT,
    tax_5 DECIMAL(10,4),
    total DECIMAL(12,4),
    transaction_time VARCHAR(20),
    original_date VARCHAR(30),
    payment VARCHAR(30),
    cogs DECIMAL(12,4),
    gross_margin_percentage DECIMAL(10,8),
    gross_income DECIMAL(12,4),
    rating DECIMAL(4,2),
    clean_date DATE
);

-- All sales record
SELECT *
FROM supermarket_sales;

-- Product name and categories
SELECT product_line
FROM supermarket_sales;

-- unique product categories 
SELECT DISTINCT product_line
FROM supermarket_sales;

-- Unique regions
SELECT DISTINCT city
FROM supermarket_sales;

-- transactions from selected region
SELECT *
FROM supermarket_sales
WHERE city = 'Yangon';

-- 6 we use 500 as threshold
SELECT *
FROM supermarket_sales
WHERE total > 500;   

-- Arrange sales from highest to lowest.
SELECT *
FROM supermarket_sales
ORDER BY total DESC;

--  Arrange sales from lowest to highest
SELECT *
FROM supermarket_sales
ORDER BY total ASC;

-- total no of transactions
SELECT COUNT(*) AS total_transactions
FROM supermarket_sales;

-- Total Sales
SELECT SUM(total) AS total_sales
FROM supermarket_sales;

-- total profit
SELECT SUM(gross_income) AS total_profit
FROM supermarket_sales;

-- avg transcation sales
SELECT AVG(total) AS average_sales
FROM supermarket_sales;

-- highest value   
SELECT MAX(total) AS highest_sales
FROM supermarket_sales;

 -- Min value
 SELECT MIN(total) AS lowest_sales
FROM supermarket_sales;

-- Category wise total sales 
SELECT product_line,
SUM(total) AS total_sales
FROM supermarket_sales
GROUP BY product_line;

-- Region wise total sales
SELECT city,
SUM(total) AS total_sales
FROM supermarket_sales
GROUP BY city;

-- Product wise quantity sold 
SELECT product_line,
SUM(quantity) AS total_quantity
FROM supermarket_sales
GROUP BY product_line;

-- category wise profit
SELECT product_line,
SUM(gross_income) AS total_profit
FROM supermarket_sales
GROUP BY product_line;

-- region wise transaction count
SELECT city,
COUNT(*) AS total_transactions
FROM supermarket_sales
GROUP BY city;

-- Highest selling prduct by total sales
SELECT product_line,
SUM(total) AS total_sales
FROM supermarket_sales
GROUP BY product_line
ORDER BY total_sales DESC
LIMIT 1;


 
