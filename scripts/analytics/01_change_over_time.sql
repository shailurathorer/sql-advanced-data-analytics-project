/*
===============================================================================
Change Over Time Analysis (Trends)
===============================================================================
Purpose:
    - Track how sales, customers, and quantity change over time.
    - Spot trends and seasonality.

Requires:
    - gold.fact_sales (run init_database.sql, ddl_gold.sql, load_gold.sql first)
===============================================================================
*/

-- Seasonality: sales by month number (all years combined)
SELECT
    MONTH(order_date) AS order_month,
    SUM(sales_amount) AS total_sales
FROM gold.fact_sales
WHERE order_date IS NOT NULL
GROUP BY MONTH(order_date)
ORDER BY MONTH(order_date);

-- Sales by year
SELECT
    YEAR(order_date) AS order_year,
    SUM(sales_amount) AS total_sales
FROM gold.fact_sales
WHERE order_date IS NOT NULL
GROUP BY YEAR(order_date)
ORDER BY YEAR(order_date);

-- Sales, customers, and quantity by year and month
SELECT
    DATE_FORMAT(order_date, '%Y-%m-01') AS order_month,
    SUM(sales_amount)                   AS total_sales,
    COUNT(DISTINCT customer_key)        AS total_customers,
    SUM(quantity)                       AS total_quantity
FROM gold.fact_sales
WHERE order_date IS NOT NULL
GROUP BY DATE_FORMAT(order_date, '%Y-%m-01')
ORDER BY DATE_FORMAT(order_date, '%Y-%m-01');
