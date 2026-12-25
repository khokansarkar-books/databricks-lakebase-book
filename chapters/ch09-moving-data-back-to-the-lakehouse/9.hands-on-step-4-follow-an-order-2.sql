-- Mastering Databricks Lakebase, January 2027 edition
-- Chapter 9 hands-on, Step 4: Follow an order
-- As printed in the book. See ERRATA.md for corrections.

SELECT _pg_change_type, status, total_amount, _pg_xid, _timestamp
FROM   main.shopstream_bronze.lb_orders_history
WHERE  order_id = <id>
ORDER  BY _sort_by;
