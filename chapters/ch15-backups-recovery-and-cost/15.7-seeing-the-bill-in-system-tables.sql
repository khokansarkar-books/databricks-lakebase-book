-- Mastering Databricks Lakebase, January 2027 edition
-- Section 15.7 Seeing the bill in system tables
-- As printed in the book. See ERRATA.md for corrections.

-- Lakebase usage and list cost by day and SKU, last 30 days
SELECT u.usage_date,
       u.sku_name,
       sum(u.usage_quantity)                                   AS quantity,
       u.usage_unit,
       sum(u.usage_quantity * p.pricing.effective_list.default) AS list_cost
FROM   system.billing.usage u
JOIN   system.billing.list_prices p
  ON   u.sku_name = p.sku_name
 AND   u.usage_start_time >= p.price_start_time
 AND  (p.price_end_time IS NULL OR u.usage_start_time < p.price_end_time)
WHERE  (u.sku_name LIKE '%DATABASE_SERVERLESS%' OR u.sku_name LIKE '%DATABRICKS_STORAGE%')
  AND  u.usage_date >= current_date() - INTERVAL 30 DAYS
GROUP  BY u.usage_date, u.sku_name, u.usage_unit
ORDER  BY u.usage_date, list_cost DESC;
