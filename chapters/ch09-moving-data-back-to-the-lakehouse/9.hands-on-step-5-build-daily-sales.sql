-- Mastering Databricks Lakebase, January 2027 edition
-- Chapter 9 hands-on, Step 5: Build daily sales
-- As printed in the book. See ERRATA.md for corrections.

SELECT date(placed_at) AS sale_date,
       count(*)          AS orders,
       sum(total_amount) AS revenue
FROM   main.shopstream_silver.orders_current
WHERE  status <> 'cancelled'
GROUP  BY date(placed_at)
ORDER  BY sale_date DESC;
