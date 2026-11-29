# Retail Sales & Customer Analytics (SQL)

A relational database schema and analytical SQL query suite built to solve common e-commerce and retail reporting questions.

## Database Schema
- **`customers`**: Stores customer profile details and city demographics (`PRIMARY KEY: customer_id`).
- **`products`**: Stores product catalog, category, and unit pricing (`PRIMARY KEY: product_id`).
- **`orders`**: Normalized fact table linking customers and products via `FOREIGN KEY` constraints with positive-quantity validation.

## Key SQL Concepts Demonstrated
- **Relational Modeling & Constraints:** `PRIMARY KEY`, `FOREIGN KEY`, `NOT NULL`, and `CHECK` constraints.
- **Multi-Table Joins:** `INNER JOIN` for revenue attribution and `LEFT JOIN` to identify unsold inventory.
- **Aggregations & Filtering:** `GROUP BY`, `SUM()`, `COUNT(DISTINCT ...)`, `AVG()`, and `HAVING` clauses.
- **Subqueries:** Dynamic filtering for above-average order values.

## Files
- `schema_and_data.sql` — DDL table definitions and sample DML insert records.
- `analytics_queries.sql` — 6 business intelligence queries covering revenue, customer spend, and inventory gaps.
