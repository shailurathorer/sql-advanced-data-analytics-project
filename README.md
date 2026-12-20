# SQL Advanced Data Analytics Project

Advanced SQL analytics on a star schema: trends, running totals, year-over-year performance, part-to-whole, segmentation, and customer/product KPI reports.

This project builds on the Gold layer of my [SQL Data Warehouse Project](https://github.com/shailurathorer/sql-data-warehouse-project). The three Gold tables were exported to CSV and are loaded here into a separate database, so this project runs on its own.

---

## Project Overview

The goal is to turn clean, business-ready data into insights using advanced SQL. The project covers:

1. **Change Over Time**: sales, customers, and quantity by month and year, plus seasonality.
2. **Cumulative Analysis**: running totals and running average price.
3. **Performance Analysis**: each product's yearly sales compared with its own average and the previous year.
4. **Part-to-Whole**: which categories contribute the most to total sales.
5. **Data Segmentation**: products by cost range, customers by spending behavior (VIP, Regular, New).
6. **Reporting**: two reusable report views, `report_customers` and `report_products`.

## Data Model (Star Schema)

| Table | Type | Description |
|---|---|---|
| `gold.dim_customers` | Dimension | Customer details with demographic and geographic data |
| `gold.dim_products` | Dimension | Product details, category, cost, and product line |
| `gold.fact_sales` | Fact | Sales transactions linked to customers and products |

## Reports

**Customer Report** (`gold.report_customers`)
- Fields: name, age, age group, customer segment (VIP, Regular, New)
- Metrics: total orders, total sales, total quantity, total products, lifespan
- KPIs: recency, average order value, average monthly spend

**Product Report** (`gold.report_products`)
- Fields: product name, category, subcategory, cost
- Segments: High-Performer, Mid-Range, Low-Performer
- Metrics: total orders, total sales, total quantity, total customers, lifespan
- KPIs: recency, average order revenue, average monthly revenue

## Repository Structure

```
sql-advanced-data-analytics-project/
├── datasets/
│   ├── README.md
│   ├── gold.dim_customers.csv
│   ├── gold.dim_products.csv
│   └── gold.fact_sales.csv
├── scripts/
│   ├── init_database.sql
│   ├── gold/
│   │   ├── ddl_gold.sql
│   │   └── load_gold.sql
│   ├── analytics/
│   │   ├── 01_change_over_time.sql
│   │   ├── 02_cumulative_analysis.sql
│   │   ├── 03_performance_analysis.sql
│   │   ├── 04_part_to_whole.sql
│   │   └── 05_data_segmentation.sql
│   └── reports/
│       ├── report_customers.sql
│       └── report_products.sql
├── LICENSE
└── README.md
```

## How to Run

Tools: MySQL Server and MySQL Workbench.

1. Copy the three CSV files from `datasets/` into your MySQL Uploads folder:
   `C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/`
2. Run the scripts in this order:
   1. `scripts/init_database.sql`
   2. `scripts/gold/ddl_gold.sql`
   3. `scripts/gold/load_gold.sql`
   4. Any file in `scripts/analytics/`
   5. `scripts/reports/report_customers.sql` and `scripts/reports/report_products.sql`
3. Query the reports:
   ```sql
   SELECT * FROM gold.report_customers;
   SELECT * FROM gold.report_products;
   ```

**Notes**
- `init_database.sql` drops and recreates the database. Running it deletes any existing data in it.
- If the `LOAD DATA` step fails, run `SHOW VARIABLES LIKE 'secure_file_priv';` and make sure the CSV files are in the folder it shows.
- Recency is measured from the latest order date in the data, not from today's date, because the dataset is historical.

## Skills Demonstrated

- Window functions (`SUM() OVER`, `AVG() OVER`, `LAG`)
- CTEs and subqueries
- Date functions and time-series analysis
- Customer and product segmentation with `CASE`
- KPI design and reusable report views

## About Me

Hi, I'm Shailu Rathore, a data engineer learner. Connect with me on [GitHub](https://github.com/shailurathorer).

## License

This project is licensed under the MIT License.
