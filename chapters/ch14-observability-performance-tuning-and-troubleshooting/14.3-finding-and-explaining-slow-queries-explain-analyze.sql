-- Mastering Databricks Lakebase, January 2027 edition
-- Section 14.3 Finding and explaining slow queries, "EXPLAIN ANALYZE"
-- As printed in the book. See ERRATA.md for corrections.

EXPLAIN (ANALYZE, BUFFERS)
SELECT o.order_id, o.total_amount
FROM   shop.orders o
WHERE  o.customer_id = 42
ORDER  BY o.placed_at DESC
LIMIT  20;
