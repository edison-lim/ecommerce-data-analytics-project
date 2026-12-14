
-- ============================================================
-- E-COMMERCE DATA ANALYTICS PROJECT
-- SQL BUSINESS ANALYSIS
--
-- Database: ecommerce.db
-- Table: sales
-- Total Records: 51,271
--
-- Description:
-- This file contains 10 SQL queries used to analyze
-- sales, profitability, customers, products, and shipping.
-- ============================================================


-- ============================================================
-- 1. TOP 10 PROFITABLE PRODUCTS
-- Objective: Identify the 10 products generating the highest
-- total profit.
-- ============================================================

SELECT
    product_name,
    SUM(profit) AS total_profit
FROM sales
GROUP BY product_name
ORDER BY total_profit DESC
LIMIT 10;


-- ============================================================
-- 2. TOP 10 CUSTOMERS BY SALES
-- Objective: Identify the 10 customers generating the highest
-- total sales revenue.
-- ============================================================

SELECT
    customer_name,
    SUM(sales) AS total_sales
FROM sales
GROUP BY customer_name
ORDER BY total_sales DESC
LIMIT 10;


-- ============================================================
-- 3. REGION-WISE TOTAL SALES
-- Objective: Compare total sales across different regions.
-- ============================================================

SELECT
    region,
    SUM(sales) AS total_sales
FROM sales
GROUP BY region
ORDER BY total_sales DESC;


-- ============================================================
-- 4. AVERAGE PROFIT BY CATEGORY
-- Objective: Calculate the average profit for each product
-- category.
-- ============================================================

SELECT
    category,
    AVG(profit) AS avg_profit
FROM sales
GROUP BY category
ORDER BY avg_profit DESC;


-- ============================================================
-- 5. HIGHEST DISCOUNT CATEGORY
-- Objective: Identify which product category has the highest
-- average discount.
-- ============================================================

SELECT
    category,
    AVG(discount) AS avg_discount
FROM sales
GROUP BY category
ORDER BY avg_discount DESC;


-- ============================================================
-- 6. NEGATIVE-PROFIT ORDERS
-- Objective: Identify records with negative profit.
-- ============================================================

SELECT
    order_id,
    product_name,
    profit
FROM sales
WHERE profit < 0
ORDER BY profit ASC;


-- ============================================================
-- 7. MONTHLY SALES TREND
-- Objective: Analyze how total sales change over time.
-- ============================================================

WITH parsed_dates AS (
    SELECT
        CAST(
            SUBSTR("Month-Year", 1,
                INSTR("Month-Year", '/') - 1
            ) AS INTEGER
        ) AS month,

        CAST(
            SUBSTR(
                SUBSTR("Month-Year", INSTR("Month-Year", '/') + 1),
                INSTR(
                    SUBSTR("Month-Year", INSTR("Month-Year", '/') + 1),
                    '/'
                ) + 1
            ) AS INTEGER
        ) AS year,

        sales
    FROM sales
)

SELECT
    year,
    month,
    SUM(sales) AS monthly_sales
FROM parsed_dates
GROUP BY year, month
ORDER BY year ASC, month ASC;


-- ============================================================
-- 8. MARKET-WISE REVENUE
-- Objective: Compare total sales revenue across markets.
-- ============================================================

SELECT
    market,
    SUM(sales) AS total_sales
FROM sales
GROUP BY market
ORDER BY total_sales DESC;


-- ============================================================
-- 9. TOP-PERFORMING SUBCATEGORIES
-- Objective: Rank product subcategories by total profit.
-- ============================================================

SELECT
    sub_category,
    SUM(profit) AS total_profit
FROM sales
GROUP BY sub_category
ORDER BY total_profit DESC;


-- ============================================================
-- 10. SHIP MODE USAGE
-- Objective: Compare the usage of different shipping methods.
-- ============================================================

SELECT
    ship_mode,
    COUNT(DISTINCT order_id) AS total_orders
FROM sales
GROUP BY ship_mode
ORDER BY total_orders DESC;


-- ============================================================
-- END OF SQL BUSINESS ANALYSIS
-- ============================================================
