-- Mastering Databricks Lakebase, January 2027 edition
-- Section 7.4 Querying Lakebase from Databricks SQL
-- As printed in the book. See ERRATA.md for corrections.

-- Live orders from the last hour, straight from Postgres
SELECT order_id, status, total_amount, placed_at
FROM   shopstream_live.shop.orders
WHERE  placed_at >= current_timestamp() - INTERVAL 1 HOUR;
