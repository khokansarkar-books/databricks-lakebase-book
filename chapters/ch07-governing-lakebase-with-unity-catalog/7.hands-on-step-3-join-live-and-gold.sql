-- Mastering Databricks Lakebase, January 2027 edition
-- Chapter 7 hands-on, Step 3: Join live and gold
-- As printed in the book. See ERRATA.md for corrections.

SELECT o.order_id, o.status, o.total_amount, g.ltv_band
FROM   shopstream_live.shop.orders           AS o
JOIN   main.shopstream_gold.customer_ltv      AS g USING (customer_id)
WHERE  o.status = 'paid'
  AND  g.ltv_band = 'high'
ORDER  BY o.placed_at DESC
LIMIT  20;
