-- Mastering Databricks Lakebase, January 2027 edition
-- Section 9.6 Lakebase as the source of a medallion pipeline
-- As printed in the book. See ERRATA.md for corrections.

-- Silver input: drop the before-images, keep inserts, after-images and deletes
CREATE OR REFRESH STREAMING TABLE orders_changes AS
SELECT * FROM STREAM(main.shopstream_bronze.lb_orders_history)
WHERE  _pg_change_type <> 'update_preimage';

-- Silver: the current state of every order
CREATE OR REFRESH STREAMING TABLE orders_silver;

CREATE FLOW orders_cdc AS AUTO CDC INTO orders_silver
FROM   STREAM(orders_changes)
KEYS   (order_id)
APPLY AS DELETE WHEN _pg_change_type = 'delete'
SEQUENCE BY _sort_by
COLUMNS * EXCEPT (_pg_change_type, _pg_lsn, _pg_xid, _timestamp, _sort_by)
STORED AS SCD TYPE 1;

-- Gold: daily sales for reporting
CREATE OR REFRESH MATERIALIZED VIEW daily_sales AS
SELECT date(placed_at) AS sale_date,
       count(*)         AS orders,
       sum(total_amount) AS revenue
FROM   orders_silver
WHERE  status <> 'cancelled'
GROUP  BY date(placed_at);
