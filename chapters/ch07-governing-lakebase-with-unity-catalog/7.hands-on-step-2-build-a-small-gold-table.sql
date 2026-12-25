-- Mastering Databricks Lakebase, January 2027 edition
-- Chapter 7 hands-on, Step 2: Build a small gold table
-- As printed in the book. See ERRATA.md for corrections.

CREATE SCHEMA IF NOT EXISTS main.shopstream_gold;

CREATE OR REPLACE TABLE main.shopstream_gold.customer_ltv AS
SELECT customer_id,
       sum(total_amount) AS lifetime_value,
       CASE WHEN sum(total_amount) >= 1000 THEN 'high'
            WHEN sum(total_amount) >= 300  THEN 'medium'
            ELSE 'low' END AS ltv_band
FROM   shopstream_live.shop.orders
WHERE  status <> 'cancelled'
GROUP  BY customer_id;
