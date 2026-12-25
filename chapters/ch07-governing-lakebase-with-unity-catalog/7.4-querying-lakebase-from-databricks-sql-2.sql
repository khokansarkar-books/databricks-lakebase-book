-- Mastering Databricks Lakebase, January 2027 edition
-- Section 7.4 Querying Lakebase from Databricks SQL
-- As printed in the book. See ERRATA.md for corrections.

-- Today's orders from high-value customers
SELECT o.order_id,
       o.total_amount,
       g.ltv_band
FROM   shopstream_live.shop.orders   AS o
JOIN   analytics.gold.customer_ltv    AS g USING (customer_id)
WHERE  o.placed_at >= current_date()
  AND  g.ltv_band = 'top_5_percent';
