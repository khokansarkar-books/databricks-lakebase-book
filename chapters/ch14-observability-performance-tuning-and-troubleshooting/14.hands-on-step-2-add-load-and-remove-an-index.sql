-- Mastering Databricks Lakebase, January 2027 edition
-- Chapter 14 hands-on, Step 2: Add load and remove an index
-- As printed in the book. See ERRATA.md for corrections.

-- Make orders big enough to matter
INSERT INTO shop.orders (customer_id, total, created_at)
SELECT (random() * 50000)::int + 1,
       round((random() * 200)::numeric, 2),
       now() - (random() * interval '365 days')
FROM   generate_series(1, 2000000);

ANALYZE shop.orders;

-- Simulate a missing index
DROP INDEX IF EXISTS shop.orders_customer_created_idx;

SELECT pg_stat_statements_reset();
