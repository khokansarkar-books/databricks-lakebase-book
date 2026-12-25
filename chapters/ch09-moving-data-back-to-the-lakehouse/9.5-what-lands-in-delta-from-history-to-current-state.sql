-- Mastering Databricks Lakebase, January 2027 edition
-- Section 9.5 What lands in Delta, "From history to current state"
-- As printed in the book. See ERRATA.md for corrections.

CREATE OR REPLACE VIEW main.shopstream_silver.orders_current AS
SELECT * EXCEPT (rn, _pg_change_type, _pg_lsn, _pg_xid, _timestamp, _sort_by)
FROM (
  SELECT *,
         row_number() OVER (PARTITION BY order_id ORDER BY _sort_by DESC) AS rn
  FROM   main.shopstream_bronze.lb_orders_history
  WHERE  _pg_change_type IN ('insert', 'update_postimage', 'delete')
)
WHERE rn = 1
  AND _pg_change_type <> 'delete';
