-- Mastering Databricks Lakebase, January 2027 edition
-- Chapter 9 hands-on, Step 4: Follow an order
-- As printed in the book. See ERRATA.md for corrections.

INSERT INTO shop.orders (customer_id, total_amount)
VALUES (42, 89.50)
RETURNING order_id;                       -- note the id

UPDATE shop.orders SET status = 'paid' WHERE order_id = <id>;
