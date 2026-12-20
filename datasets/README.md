# Datasets

These CSV files are exported from the Gold layer of the [SQL Data Warehouse Project](https://github.com/shailurathorer/sql-data-warehouse-project) and are loaded by `scripts/gold/load_gold.sql`.

| File | Table | Description |
|---|---|---|
| `gold.dim_customers.csv` | `gold.dim_customers` | Customer dimension: names, country, marital status, gender, birthdate |
| `gold.dim_products.csv` | `gold.dim_products` | Product dimension: name, category, subcategory, cost, product line |
| `gold.fact_sales.csv` | `gold.fact_sales` | Sales facts: orders with dates, sales amount, quantity, and price |

## Format

- Comma-separated, with a header row.
- Text values are wrapped in double quotes, so product names containing commas stay in one column.
- Dates use the `YYYY-MM-DD` format.

## Relationships

- `fact_sales.customer_key` links to `dim_customers.customer_key`
- `fact_sales.product_key` links to `dim_products.product_key`
