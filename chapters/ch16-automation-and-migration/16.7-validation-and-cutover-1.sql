-- Mastering Databricks Lakebase, January 2027 edition
-- Section 16.7 Validation and cutover
-- As printed in the book. See ERRATA.md for corrections.

-- Row counts
SELECT 'orders' AS t, count(*) FROM shop.orders
UNION ALL SELECT 'order_items', count(*) FROM shop.order_items
UNION ALL SELECT 'customers', count(*) FROM shop.customers;

-- A content checksum on a stable slice
SELECT md5(string_agg(order_id::text || ':' || total_amount::text, ',' ORDER BY order_id))
FROM   shop.orders
WHERE  placed_at < '2026-11-01';
