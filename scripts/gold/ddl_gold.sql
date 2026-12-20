/*
===============================================================================
DDL Script: Create Gold Tables
===============================================================================
Script Purpose:
    Creates the star schema tables in the 'gold' schema:
    - gold.dim_customers
    - gold.dim_products
    - gold.fact_sales
    Existing tables are dropped first, so the script can be re-run.
===============================================================================
*/

DROP TABLE IF EXISTS gold.fact_sales;
DROP TABLE IF EXISTS gold.dim_products;
DROP TABLE IF EXISTS gold.dim_customers;

CREATE TABLE gold.dim_customers (
    customer_key    INT,
    customer_id     INT,
    customer_number VARCHAR(50),
    first_name      VARCHAR(50),
    last_name       VARCHAR(50),
    country         VARCHAR(50),
    marital_status  VARCHAR(50),
    gender          VARCHAR(50),
    birthdate       DATE,
    create_date     DATE
);

CREATE TABLE gold.dim_products (
    product_key          INT,
    product_id           INT,
    product_number       VARCHAR(50),
    product_name         VARCHAR(50),
    category_id          VARCHAR(50),
    category             VARCHAR(50),
    subcategory          VARCHAR(50),
    maintenance_required VARCHAR(50),
    cost                 INT,
    product_line         VARCHAR(50),
    start_date           DATE
);

CREATE TABLE gold.fact_sales (
    order_number  VARCHAR(50),
    product_key   INT,
    customer_key  INT,
    order_date    DATE,
    shipping_date DATE,
    due_date      DATE,
    sales_amount  INT,
    quantity      INT,
    price         INT
);
