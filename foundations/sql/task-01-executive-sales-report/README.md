# Task 01: Executive Sales Report — Multi-Table Joins & Data Quality

## Overview
This task focuses on building an end-of-month executive sales report and performing a relational data quality audit for **CartGrid E-commerce** using PostgreSQL and `pgAdmin 4`. The deliverables include a consolidated multi-table SQL script, a CSV export of high-value customer sales, and an executive communication summarizing orphan-record anomalies.

## Objectives
- Initialize a relational schema (`customers`, `products`, `orders`) using `SERIAL` primary keys in PostgreSQL.
- Consolidate data across three tables using multi-table `INNER JOIN` operations with single-letter table aliases (`C`, `O`, `P`).
- Filter records using `WHERE`, `AND`, and wildcard pattern matching (`LIKE 'Tech%'`).
- Aggregate customer revenue with `SUM()`, `GROUP BY`, and post-aggregation filtering (`HAVING SUM(P.price) > 50`).
- Detect orphan records (orders referencing non-existent customer IDs) using a `LEFT JOIN` anti-join pattern (`WHERE C.id IS NULL`).
- Communicate data integrity findings and join-type impacts clearly to executive leadership.

## Technologies & Concepts
- **Database Engine:** PostgreSQL
- **Management Tool:** pgAdmin 4
- **Query Language:** SQL (DDL, DML, DQL)
- **Core Concepts:** Relational Data Modeling, Multi-Table `INNER JOIN`, `LEFT JOIN` Anti-Join Pattern, Wildcard Filtering (`LIKE`), Aggregate Functions (`SUM`, `GROUP BY`, `HAVING`), Referential Integrity & Orphan Records

## Deliverables & Project Structure
- `README.md` — Task documentation
- `sales_report_queries.sql` — Consolidated sales query & orphan record check query
- `report_export.csv` — Exported high-value Tech sales report (> $50)
- `vp_email_reply.txt` — Executive summary of data quality findings & join impact

## Key Findings & Results
- **Orphan Records Detected:** Identified **3 orphan order records** (`order_id`: 48, 49, 50) linked to non-existent customer IDs (`999`, `888`, `777`).
- **Financial & Reporting Impact:** Because all 3 orphan transactions were completed Tech orders totaling **$950.00**, the `INNER JOIN` in the primary sales report silently excluded them—reducing the underlying valid order count from **50 total orders** down to **47 customer-linked orders**.

## How to Run
1. Open **pgAdmin 4**, create a database (e.g., `cartgrid_db`), and open the **Query Tool**.
2. Execute the baseline schema and seed script (`cartgrid_setup.sql`) to populate the `customers`, `products`, and `orders` tables.
3. Run the first query in `sales_report_queries.sql` and export the output grid as `report_export.csv`.
4. Run the second query in `sales_report_queries.sql` to audit and verify the 3 orphan records.

## Key Learnings
- **Logical Query Execution Order (`WHERE` vs. `HAVING`):** `WHERE` filters individual rows before grouping, whereas `HAVING` filters aggregated groups after `SUM()` and `GROUP BY` execute.
- **Silent Data Exclusion with `INNER JOIN`:** While `INNER JOIN` guarantees clean, matched reporting rows, it masks referential integrity gaps; pairing `LEFT JOIN` with `IS NULL` is essential for auditing unlinked records.
- **PostgreSQL Case Sensitivity:** String comparisons with `=` are case-sensitive in PostgreSQL (`'Completed'` vs. `'completed'`), requiring exact schema value verification.