/*
===============================================================================
Data Segmentation
===============================================================================
Purpose:
    - Group products into cost ranges.
    - Group customers into VIP, Regular, and New segments.

Requires:
    - gold.fact_sales, gold.dim_products, gold.dim_customers
===============================================================================
*/

-- Segment products into cost ranges and count the products in each
WITH product_segments AS (
    SELECT
        product_key,
        product_name,
        cost,
        CASE
            WHEN cost < 100  THEN 'Below 100'
            WHEN cost < 500  THEN '100-500'
            WHEN cost < 1000 THEN '500-1000'
            ELSE 'Above 1000'
        END AS cost_range
    FROM gold.dim_products
)
SELECT
    cost_range,
    COUNT(product_key) AS total_products
FROM product_segments
GROUP BY cost_range
ORDER BY total_products DESC;

/*
Group customers into three segments based on spending behavior:
    - VIP:     at least 12 months of history and spending more than 5,000.
    - Regular: at least 12 months of history and spending 5,000 or less.
    - New:     lifespan less than 12 months.
*/
WITH customer_spending AS (
    SELECT
        c.customer_key,
        SUM(f.sales_amount)                                  AS total_spending,
        MIN(f.order_date)                                    AS first_order,
        MAX(f.order_date)                                    AS last_order,
        TIMESTAMPDIFF(MONTH, MIN(f.order_date), MAX(f.order_date)) AS lifespan
    FROM gold.fact_sales f
    LEFT JOIN gold.dim_customers c ON c.customer_key = f.customer_key
    GROUP BY c.customer_key
)
SELECT
    customer_segment,
    COUNT(customer_key) AS total_customers
FROM (
    SELECT
        customer_key,
        CASE
            WHEN lifespan >= 12 AND total_spending > 5000  THEN 'VIP'
            WHEN lifespan >= 12 AND total_spending <= 5000 THEN 'Regular'
            ELSE 'New'
        END AS customer_segment
    FROM customer_spending
) t
GROUP BY customer_segment
ORDER BY total_customers DESC;
