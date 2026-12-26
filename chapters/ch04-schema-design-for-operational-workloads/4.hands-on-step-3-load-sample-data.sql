-- Mastering Databricks Lakebase, January 2027 edition
-- Chapter 4 hands-on, Step 3: Load sample data
-- As printed in the book. See ERRATA.md for corrections.

INSERT INTO shop.customers (email, full_name)
SELECT 'customer' || g || '@example.com', 'Customer ' || g
FROM   generate_series(1, 50000) AS g;

INSERT INTO shop.loyalty_accounts (customer_id, points)
SELECT customer_id, 1000 FROM shop.customers;

INSERT INTO shop.orders (customer_id, status, total_amount, placed_at)
SELECT 1 + (random() * 49999)::int,
       (ARRAY['placed','paid','shipped','delivered'])[1 + (random() * 3)::int],
       round((random() * 300)::numeric, 2),
       now() - random() * interval '365 days'
FROM   generate_series(1, 500000);

VACUUM (ANALYZE) shop.customers, shop.orders;   -- statistics, plus the visibility map for index-only scans
