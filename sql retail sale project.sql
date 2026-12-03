---------------------------------------------
 -- RETAIL SALES ANALYSIS - SQL PROJECT --
----------------------------------------------

-- creation of database --
create database retail;
use retail;

-- creation of table --
CREATE TABLE retail_sales
(
    transaction_id INT PRIMARY KEY,
    sale_date DATE,
    sale_time TIME,
    customer_id INT,
    gender VARCHAR(15),
    age INT,
    category VARCHAR(30),
    price_per_unit DECIMAL(10,2),
    quantity INT,
    cogs DECIMAL(10,2),
    total_sale DECIMAL(10,2)
);

-- table description --
DESCRIBE retail_sales;

-- inserting null values also for data cleaning --
INSERT INTO retail_sales
(transaction_id, sale_date, sale_time, customer_id,
 gender, age, category, price_per_unit, quantity, cogs, total_sale)
VALUES
(60, '2022-02-02', '09:51:00', 137,
 'Female', 57, 'Beauty', NULL, NULL, NULL, NULL),
(309, '2022-07-05', '11:33:00', 42,
 'Male', 33, 'Clothing', NULL, NULL, NULL, NULL),
(394, '2022-08-26', '08:59:00', 64,
 'Female', 18, 'Beauty', NULL, NULL, NULL, NULL);
 
 -- count total records in a table --
 SELECT COUNT(*) AS total_records
FROM retail_sales;

-- view the records --
SELECT * FROM retail_sales;

----------------------------------
       -- DATA CLEANING --
----------------------------------

-- Find rows with missing values --
SELECT * FROM retail_sales 
WHERE transaction_id IS NULL    
OR sale_date IS NULL    
OR sale_time IS NULL    
OR customer_id IS NULL    
OR gender IS NULL    
OR age IS NULL    
OR category IS NULL    
OR quantity IS NULL    
OR price_per_unit IS NULL    
OR cogs IS NULL    
OR total_sale IS NULL; 

-- Delete rows with missing values --
DELETE FROM retail_sales 
WHERE transaction_id IS NULL    
OR sale_date IS NULL    
OR sale_time IS NULL    
OR customer_id IS NULL    
OR gender IS NULL    
OR age IS NULL    
OR category IS NULL    
OR quantity IS NULL    
OR price_per_unit IS NULL    
OR cogs IS NULL    
OR total_sale IS NULL; 

-- turn off safe update mode --
SET sql_safe_updates=0;

-- Standardize gender values (M to Male ,F to Female) --
SELECT DISTINCT gender
FROM retail_sales;

UPDATE retail_sales
SET gender = 'Male'
WHERE gender = 'M';

UPDATE retail_sales
SET gender = 'Female'
WHERE gender = 'F';

-- verify cleaned data --
SELECT *
FROM retail_sales;


----------------------------------------------
-- BUSINESS QUESTIONS AND SQL ANALYSIS --
----------------------------------------------

-- Sales on 5th November 2022 --
SELECT *
FROM retail_sales
WHERE sale_date = "2022-11-05";

-- Clothing Transactions with Quantity > 2 in November 2022 --
SELECT *
FROM retail_sales
WHERE category = 'Clothing'
  AND quantity > 2
  AND sale_date >= '2022-11-01'
  AND sale_date < '2022-12-01'
ORDER BY quantity;

--  Total Sales and Total Orders by Category --
SELECT
    category,
    SUM(total_sale) AS net_sales,
    COUNT(transaction_id) AS total_orders
FROM retail_sales
GROUP BY category
ORDER BY net_sales DESC;

--  Average Age of Beauty Customers --
SELECT ROUND(AVG(age), 2) AS avg_customer_age
FROM retail_sales
WHERE category = 'Beauty';

-- High-Value Transactions Above 1000 --
SELECT *
FROM retail_sales
WHERE total_sale > 1000
ORDER BY total_sale DESC;

-- Total Transactions by Gender and Category --
SELECT
    gender,
    category,
    COUNT(transaction_id) AS total_transactions
FROM retail_sales
GROUP BY gender, category
ORDER BY category, gender;

--  Best Selling Month in Each Year --
WITH monthly_sales AS (
    SELECT
        EXTRACT(YEAR FROM sale_date) AS year,
        EXTRACT(MONTH FROM sale_date) AS month,
        SUM(total_sale) AS total_sales,
        RANK() OVER (
            PARTITION BY EXTRACT(YEAR FROM sale_date)
            ORDER BY SUM(total_sale) DESC
        ) AS rnk
    FROM retail_sales
    GROUP BY 1, 2
)
SELECT *
FROM monthly_sales
WHERE rnk = 1;

-- Top 5 Customers by Total Sales --
SELECT
    customer_id,
    SUM(total_sale) AS total_sales
FROM retail_sales
GROUP BY customer_id
ORDER BY total_sales DESC
LIMIT 5;

--  Unique Customers by Category --
SELECT
    category,
    COUNT(DISTINCT customer_id) AS unique_customers
FROM retail_sales
GROUP BY category
ORDER BY unique_customers DESC;

--  Total Orders by Time of Day (Morning / Afternoon / Evening) --
SELECT
    CASE
        WHEN sale_time < TIME '12:00:00' THEN 'MORNING'
        WHEN sale_time < TIME '18:00:00' THEN 'AFTERNOON'
        ELSE 'EVENING'
    END AS shift,
    COUNT(*) AS total_orders
FROM retail_sales
GROUP BY shift
ORDER BY total_orders DESC;

----------------------------
    -- VALIDATION --
----------------------------

-- Total Records Count --
SELECT COUNT(*) AS total_records
FROM retail_sales;

-- Overall Total sales --
SELECT SUM(total_sale) AS overall_sales
FROM retail_sales;

-- Check duplicate transaction IDs --
SELECT transaction_id, COUNT(*) AS duplicate_count
FROM retail_sales
GROUP BY transaction_id
HAVING COUNT(*) > 1;






