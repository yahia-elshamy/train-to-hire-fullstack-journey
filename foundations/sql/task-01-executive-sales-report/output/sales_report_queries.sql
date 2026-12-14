-- ==============================================================================
-- Setup Verification & Baseline Confirmation
-- ==============================================================================
-- Setup complete: cartgrid_setup.sql has been executed in pgAdmin 4.
-- Verified table creation (customers, products, orders with SERIAL primary keys)
-- and validated baseline CRUD operations across all three tables.
-- ==============================================================================


-- ------------------------------------------------------------------------------
-- Query 1: Executive Sales Report (Multi-Table INNER JOIN & Aggregation)
-- Purpose: Consolidate customers, orders, and products to calculate total sales
--          for high-value customers (> $50) on completed Tech category orders.
-- Export:  Export the result set of this query to 'report_export.csv'.
-- ------------------------------------------------------------------------------

SELECT 
    C.first_name, 
    C.last_name, 
    SUM(P.price) AS total_sales
FROM customers C
INNER JOIN orders O 
    ON C.id = O.customer_id
INNER JOIN products P 
    ON O.product_id = P.id
WHERE O.status = 'Completed'
  AND P.category LIKE 'Tech%'
GROUP BY 
    C.first_name, 
    C.last_name
HAVING SUM(P.price) > 50;


-- ------------------------------------------------------------------------------
-- Query 2: Data Quality Check (Orphan Records Detection)
-- Purpose: Identify orders referencing non-existent customer_id values using a
--          LEFT JOIN anti-join pattern.
-- ------------------------------------------------------------------------------

SELECT 
    O.id AS order_id, 
    O.customer_id, 
    O.product_id, 
    O.status, 
    O.order_date
FROM orders O
LEFT JOIN customers C 
    ON O.customer_id = C.id
WHERE C.id IS NULL;