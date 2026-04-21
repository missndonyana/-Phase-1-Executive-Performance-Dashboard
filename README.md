# Karoo Organics Q4 Performance Report

## Project Overview
This repository contains the database schema, data loading scripts, analytical queries, and automation scripts for the Karoo Organics Q4 Performance Report. 

## Files Included
- `schema.sql`: Contains the DDL statements for extending the database with `Sales_Targets`, `Certifications`, and `Harvest_Log`.
- `data.sql`: Contains DML statements to load baseline data and insert necessary Q4 2025 records. Since the raw CSVs were not available, this script safely seeds baseline test data as well as the newly required data using multi-row `INSERT` statements.
- `analytics.sql`: Contains SQL queries for calculating regional performance against targets and ranking the top suppliers.
- `generate_q4_report.py`: A Python script that connects to the PostgreSQL database, executes the queries, outputs a console summary, and saves the data to `q4_performance.csv`.

## Design Choices
- **Database Schema**: 
  - Primary Keys were defined using `SERIAL` for auto-incrementing IDs (e.g., `cert_id`, `harvest_id`). 
  - Foreign Keys correctly reference the `Suppliers` table to maintain referential integrity.
  - A compound Primary Key `(region, quarter)` was utilized for `Sales_Targets` since targets are unique per region and quarter.
  - The `Certifications` table has a `UNIQUE (supplier_id, certification_name)` constraint so a supplier cannot duplicate the same certification.
- **Analytics**: 
  - The performance query uses a `CASE` statement to avoid potential division by zero if a target amount happens to be 0.
  - The ranking query utilizes a Common Table Expression (CTE) combined with the `RANK()` window function partitioned by `region`. This effectively groups the calculation logically and makes the `WHERE regional_rank <= 3` filter straightforward.
- **Python Automation**:
  - Leverages `psycopg2` with environment variables for a secure database connection.
  - Wraps database operations within a `try/except/finally` block to ensure that resources are handled robustly and connections are properly closed even if an error occurs.
