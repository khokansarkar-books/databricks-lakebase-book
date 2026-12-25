-- Chapter 7, hands-on Step 3: join live Lakebase orders with the gold table.
SELECT o.order_id, o.status, o.total_amount, g.ltv_band
FROM   shopstream_live.shop.orders           AS o
JOIN   main.shopstream_gold.customer_ltv      AS g USING (customer_id)
WHERE  o.status = 'paid'
  AND  g.ltv_band = 'high'
ORDER  BY o.placed_at DESC
LIMIT  20;
