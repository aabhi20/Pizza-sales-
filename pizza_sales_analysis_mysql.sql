-- ============================================================
-- PIZZA SALES ANALYSIS
-- Database: MySQL
-- Table: pizza_sales
-- Purpose: Portfolio project SQL queries
--
-
SELECT *
FROM pizza_sales
LIMIT 10;

SELECT COUNT(*) AS total_rows
FROM pizza_sales;

DESCRIBE pizza_sales;


-- ------------------------------------------------------------
-- A. KEY PERFORMANCE INDICATORS (KPIs)
-- ------------------------------------------------------------

-- 1. Total Revenue
SELECT
    SUM(total_price) AS total_revenue
FROM pizza_sales;

-- 2. Average Order Value
SELECT
    SUM(total_price) / COUNT(DISTINCT order_id) AS average_order_value
FROM pizza_sales;

-- 3. Total Pizzas Sold
SELECT
    SUM(quantity) AS total_pizzas_sold
FROM pizza_sales;

-- 4. Total Orders
SELECT
    COUNT(DISTINCT order_id) AS total_orders
FROM pizza_sales;

-- 5. Average Pizzas Per Order
SELECT
    ROUND(
        SUM(quantity) / COUNT(DISTINCT order_id),
        2
    ) AS average_pizzas_per_order
FROM pizza_sales;


-- ------------------------------------------------------------
-- B. DAILY TREND FOR TOTAL ORDERS
-- ------------------------------------------------------------

SELECT
    DAYNAME(STR_TO_DATE(order_date, '%Y-%m-%d')) AS order_day,
    COUNT(DISTINCT order_id) AS total_orders
FROM pizza_sales
GROUP BY DAYNAME(STR_TO_DATE(order_date, '%Y-%m-%d')),
         DAYOFWEEK(STR_TO_DATE(order_date, '%Y-%m-%d'))
ORDER BY DAYOFWEEK(STR_TO_DATE(order_date, '%Y-%m-%d'));


-- ------------------------------------------------------------
-- C. MONTHLY TREND FOR TOTAL ORDERS
-- ------------------------------------------------------------

SELECT
    MONTHNAME(STR_TO_DATE(order_date, '%Y-%m-%d')) AS month_name,
    COUNT(DISTINCT order_id) AS total_orders
FROM pizza_sales
GROUP BY MONTH(STR_TO_DATE(order_date, '%Y-%m-%d')),
         MONTHNAME(STR_TO_DATE(order_date, '%Y-%m-%d'))
ORDER BY MONTH(STR_TO_DATE(order_date, '%Y-%m-%d'));


-- ------------------------------------------------------------
-- D. PERCENTAGE OF SALES BY PIZZA CATEGORY
-- ------------------------------------------------------------

SELECT
    pizza_category,
    ROUND(SUM(total_price), 2) AS total_revenue,
    ROUND(
        SUM(total_price) * 100 /
        (SELECT SUM(total_price) FROM pizza_sales),
        2
    ) AS sales_percentage
FROM pizza_sales
GROUP BY pizza_category
ORDER BY total_revenue DESC;


-- ------------------------------------------------------------
-- E. PERCENTAGE OF SALES BY PIZZA SIZE
-- ------------------------------------------------------------

SELECT
    pizza_size,
    ROUND(SUM(total_price), 2) AS total_revenue,
    ROUND(
        SUM(total_price) * 100 /
        (SELECT SUM(total_price) FROM pizza_sales),
        2
    ) AS sales_percentage
FROM pizza_sales
GROUP BY pizza_size
ORDER BY total_revenue DESC;


-- ------------------------------------------------------------
-- F. TOTAL PIZZAS SOLD BY CATEGORY
-- Example shown for February (month 2), as in the source file.
-- ------------------------------------------------------------

SELECT
    pizza_category,
    SUM(quantity) AS total_quantity_sold
FROM pizza_sales
WHERE MONTH(STR_TO_DATE(order_date, '%Y-%m-%d')) = 2
GROUP BY pizza_category
ORDER BY total_quantity_sold DESC;


-- ------------------------------------------------------------
-- G. TOP 5 PIZZAS BY REVENUE
-- ------------------------------------------------------------

SELECT
    pizza_name,
    SUM(total_price) AS total_revenue
FROM pizza_sales
GROUP BY pizza_name
ORDER BY total_revenue DESC
LIMIT 5;


-- ------------------------------------------------------------
-- H. BOTTOM 5 PIZZAS BY REVENUE
-- ------------------------------------------------------------

SELECT
    pizza_name,
    SUM(total_price) AS total_revenue
FROM pizza_sales
GROUP BY pizza_name
ORDER BY total_revenue ASC
LIMIT 5;


-- ------------------------------------------------------------
-- I. TOP 5 PIZZAS BY QUANTITY SOLD
-- ------------------------------------------------------------

SELECT
    pizza_name,
    SUM(quantity) AS total_pizzas_sold
FROM pizza_sales
GROUP BY pizza_name
ORDER BY total_pizzas_sold DESC
LIMIT 5;


-- ------------------------------------------------------------
-- J. BOTTOM 5 PIZZAS BY QUANTITY SOLD
-- ------------------------------------------------------------

SELECT
    pizza_name,
    SUM(quantity) AS total_pizzas_sold
FROM pizza_sales
GROUP BY pizza_name
ORDER BY total_pizzas_sold ASC
LIMIT 5;


-- ------------------------------------------------------------
-- K. TOP 5 PIZZAS BY NUMBER OF ORDERS
-- ------------------------------------------------------------

SELECT
    pizza_name,
    COUNT(DISTINCT order_id) AS total_orders
FROM pizza_sales
GROUP BY pizza_name
ORDER BY total_orders DESC
LIMIT 5;


-- ------------------------------------------------------------
-- L. BOTTOM 5 PIZZAS BY NUMBER OF ORDERS
-- ------------------------------------------------------------

SELECT
    pizza_name,
    COUNT(DISTINCT order_id) AS total_orders
FROM pizza_sales
GROUP BY pizza_name
ORDER BY total_orders ASC
LIMIT 5;


-- ------------------------------------------------------------
-- M. HOURLY TREND FOR TOTAL ORDERS
-- Additional MySQL analysis used in the project.
-- ------------------------------------------------------------

SELECT
    HOUR(order_time) AS order_hour,
    COUNT(DISTINCT order_id) AS total_orders
FROM pizza_sales
GROUP BY HOUR(order_time)
ORDER BY order_hour;


-- ------------------------------------------------------------
-- N. DAILY AND HOURLY ORDER TREND
-- ------------------------------------------------------------

SELECT
    DAYNAME(STR_TO_DATE(order_date, '%Y-%m-%d')) AS order_day,
    HOUR(order_time) AS order_hour,
    COUNT(DISTINCT order_id) AS total_orders
FROM pizza_sales
GROUP BY
    DAYNAME(STR_TO_DATE(order_date, '%Y-%m-%d')),
    DAYOFWEEK(STR_TO_DATE(order_date, '%Y-%m-%d')),
    HOUR(order_time)
ORDER BY
    DAYOFWEEK(STR_TO_DATE(order_date, '%Y-%m-%d')),
    order_hour;


-- ------------------------------------------------------------
-- O. OPTIONAL CATEGORY FILTER EXAMPLE
-- Example: bottom 5 pizzas by orders within the Classic category.
-- ------------------------------------------------------------

SELECT
    pizza_name,
    COUNT(DISTINCT order_id) AS total_orders
FROM pizza_sales
WHERE pizza_category = 'Classic'
GROUP BY pizza_name
ORDER BY total_orders ASC
LIMIT 5;
