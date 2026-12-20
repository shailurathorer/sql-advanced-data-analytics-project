/*
===============================================================================
Cumulative Analysis
===============================================================================
Purpose:
    - Calculate running totals and running averages over time.
    - Track overall growth and whether the business is improving.

Requires:
    - gold.fact_sales
===============================================================================
*/

-- Total sales per month and the running total over all time
SELECT
    order_date,
    total_sales,
    SUM(total_sales) OVER (ORDER BY order_date) AS running_total
FROM (
    SELECT
        DATE_FORMAT(order_date, '%Y-%m-01') AS order_date,
        SUM(sales_amount)                   AS total_sales
    FROM gold.fact_sales
    WHERE order_date IS NOT NULL
    GROUP BY DATE_FORMAT(order_date, '%Y-%m-01')
) t;

-- Running total that restarts every year
SELECT
    order_date,
    total_sales,
    SUM(total_sales) OVER (PARTITION BY YEAR(order_date) ORDER BY order_date) AS running_total_by_year
FROM (
    SELECT
        DATE_FORMAT(order_date, '%Y-%m-01') AS order_date,
        SUM(sales_amount)                   AS total_sales
    FROM gold.fact_sales
    WHERE order_date IS NOT NULL
    GROUP BY DATE_FORMAT(order_date, '%Y-%m-01')
) t;

-- Running total and running average price
-- (the average covers every month from the first one up to the current month)
SELECT
    order_date,
    total_sales,
    SUM(total_sales) OVER (ORDER BY order_date)             AS running_total,
    ROUND(AVG(avg_price) OVER (ORDER BY order_date), 2)     AS moving_average_price
FROM (
    SELECT
        DATE_FORMAT(order_date, '%Y-%m-01')                 AS order_date,
        SUM(sales_amount)                                   AS total_sales,
        ROUND(CAST(AVG(price) AS DECIMAL(10,2)), 2)         AS avg_price
    FROM gold.fact_sales
    WHERE order_date IS NOT NULL
    GROUP BY DATE_FORMAT(order_date, '%Y-%m-01')
) t;
