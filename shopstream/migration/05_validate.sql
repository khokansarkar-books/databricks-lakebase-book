-- Section 16.7: run on both sides and compare before cutover.
-- Corrected from the printed listing (see ERRATA.md): total_amount and placed_at.
SELECT 'orders' AS t, count(*) FROM shop.orders
UNION ALL SELECT 'order_items', count(*) FROM shop.order_items
UNION ALL SELECT 'customers', count(*) FROM shop.customers;

SELECT md5(string_agg(order_id::text || ':' || total_amount::text, ',' ORDER BY order_id))
FROM   shop.orders
WHERE  placed_at < '2026-11-01';
