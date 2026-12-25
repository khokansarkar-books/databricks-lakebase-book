-- Mastering Databricks Lakebase, January 2027 edition
-- Chapter 4 hands-on, Step 4: Read the plan before and after
-- As printed in the book. See ERRATA.md for corrections.

EXPLAIN ANALYZE
SELECT public_id, status, total_amount, placed_at
FROM   shop.orders
WHERE  customer_id = 1042
ORDER  BY placed_at DESC
LIMIT  20;
