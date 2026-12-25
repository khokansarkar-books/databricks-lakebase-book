-- Chapter 9, hands-on Step 5: daily sales from the current-state view.
SELECT date(placed_at) AS sale_date,
       count(*)          AS orders,
       sum(total_amount) AS revenue
FROM   main.shopstream_silver.orders_current
WHERE  status <> 'cancelled'
GROUP  BY date(placed_at)
ORDER  BY sale_date DESC;
