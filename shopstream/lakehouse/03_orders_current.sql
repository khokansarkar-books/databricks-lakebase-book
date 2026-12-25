-- Section 9.5: each order's latest state from the Lakebase Change Data Feed history table.
CREATE SCHEMA IF NOT EXISTS main.shopstream_silver;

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
