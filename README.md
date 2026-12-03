# Retail Sales Analysis Using MySQL

## 1. Project Overview

This project uses MySQL to explore retail transaction data and answer practical business questions. The analysis focuses on sales performance, product categories, customer purchasing patterns, monthly revenue, and transaction timing.

SQL is used to inspect the dataset, clean selected data-quality issues, summarize records, and produce results that can support business discussions.

## 2. Project Objectives

- Inspect the structure and completeness of the retail sales dataset.
- Identify records with missing information and standardize gender values.
- Measure sales and transaction activity by product category and customer group.
- Identify high-value transactions, top-spending customers, and best-selling months.
- Summarize transaction activity by time-of-day shift.

## 3. Tools Used

- **MySQL:** Database creation, data cleaning, querying, analysis, and validation.
- **SQL:** Data filtering, aggregation, grouping, ranking, and summarizing.

## 4. Dataset Description

The project uses a transaction-level table named `retail_sales`. Each row represents one sales transaction, identified by `transaction_id`.

| Column | Description |
|---|---|
| transaction_id | Unique transaction identifier (Primary Key) |
| sale_date | Date of transaction |
| sale_time | Time of transaction |
| customer_id | Customer identifier |
| gender | Customer gender |
| age | Customer age |
| category | Product category |
| price_per_unit | Price of one product unit |
| quantity | Number of units purchased |
| cogs | Cost of goods sold |
| total_sale | Total sales amount |

## 5. Database and Table Setup

- Created a database named `retail`.
- Created a table named `retail_sales`.
- Defined `transaction_id` as the Primary Key.
- Used appropriate data types for dates, times, customer details, and sales values.
- Inspected the table structure using `DESCRIBE`.

## 6. Data Cleaning

The following data-cleaning operations were performed using SQL:

1. Identified records containing missing values using `IS NULL`.
2. Removed incomplete records containing NULL values.
3. Checked distinct gender values.
4. Standardized gender values:
   - M → Male
   - F → Female
5. Verified the cleaned data using SELECT queries.

## 7. SQL Concepts Used

- CREATE DATABASE
- CREATE TABLE
- INSERT INTO
- SELECT
- WHERE
- AND / OR
- IS NULL
- UPDATE
- DELETE
- DISTINCT
- GROUP BY
- ORDER BY
- SUM()
- COUNT()
- AVG()
- ROUND()
- EXTRACT()
- CASE WHEN
- Common Table Expressions (CTE)
- Window Functions (RANK)
- PARTITION BY
- LIMIT
- HAVING

## 8. Business Questions and SQL Analysis

The project answers the following business questions:

1. **Sales on 5 November 2022:** Identify all transactions recorded on a specific date.
2. **Clothing Transactions with Quantity Greater Than 2:** Find Clothing transactions with more than two units purchased during November 2022.
3. **Total Sales and Orders by Category:** Compare total sales and transaction counts across product categories.
4. **Average Age of Beauty Customers:** Calculate the average age of customers purchasing Beauty products.
5. **High-Value Transactions:** Identify transactions with a total sale greater than 1,000.
6. **Transactions by Gender and Category:** Analyze transaction counts based on customer gender and product category.
7. **Best-Selling Month in Each Year:** Identify the month with the highest sales in each year using CTE and RANK().
8. **Top 5 Customers by Total Sales:** Identify the five customers who generated the highest sales.
9. **Unique Customers by Category:** Calculate the number of distinct customers purchasing from each category.
10. **Orders by Time of Day:** Analyze transaction activity during Morning, Afternoon, and Evening shifts.

## 9. Key Findings

1. **Sales Performance by Category:** Electronics generated the highest sales of ₹3,13,810, followed by Clothing at ₹3,11,070. Beauty recorded the lowest sales of ₹2,86,840.
2. **Beauty Customer Demographics:** The average age of customers purchasing Beauty products was 40.39 years.
3. **Top-Spending Customers:** Customer ID 3 recorded the highest purchases at ₹38,440, followed by Customer ID 1 at ₹30,750 and Customer ID 5 at ₹30,405.
4. **Monthly Sales Trends:** December recorded the highest sales in both years. Sales reached ₹72,880 in December 2022 and ₹69,145 in December 2023.
5. **Sales by Time of Day:** Evening recorded the highest number of transactions with 1,062 orders, followed by Morning with 558 and Afternoon with 377.
6. **Unique Customers by Category:** Clothing had the highest number of unique customers (149), followed by Electronics (144) and Beauty (141).
7. **Gender-Based Shopping Patterns:** Female customers recorded 354 Electronics transactions, while male customers recorded 353 Clothing transactions.

## 10. Business Value

- **Better Sales Decisions:** Category-wise sales analysis helps identify the highest revenue-generating products.
- **Improved Marketing:** Customer demographics and shopping patterns help businesses develop relevant marketing campaigns.
- **Customer Retention:** Identifying high-spending customers can support loyalty programs and targeted offers.
- **Seasonal Planning:** December sales trends can help businesses plan year-end promotions and inventory.
- **Operational Planning:** Higher evening transaction volumes can help management plan staffing and checkout requirements.
- **Customer Reach:** Comparing unique customers across categories helps identify opportunities to attract more customers.
- **Data-Driven Decisions:** SQL analysis transforms retail transaction data into useful business insights.

## 11. Conclusion

The Retail Sales Analysis project uses MySQL to examine sales performance and customer purchasing behaviour. Electronics generated the highest revenue, while Clothing attracted the highest number of unique customers and transactions. The analysis also identified high-spending customers, December sales peaks, customer demographics, and evening as the busiest transaction period.
These findings can help businesses improve marketing strategies, manage inventory, understand customer preferences, and plan operations more effectively. Overall, the project demonstrates how SQL can transform retail transaction data into meaningful business insights and support better decision-making.

## Author
Dasari Hemanth kumar
