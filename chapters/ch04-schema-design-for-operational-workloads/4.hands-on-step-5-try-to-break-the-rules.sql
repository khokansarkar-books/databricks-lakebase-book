-- Mastering Databricks Lakebase, January 2027 edition
-- Chapter 4 hands-on, Step 5: Try to break the rules
-- As printed in the book. See ERRATA.md for corrections.

UPDATE shop.loyalty_accounts SET points = -1 WHERE customer_id = 1;
INSERT INTO shop.customers (email, full_name) VALUES ('Mixed@Case.com', 'X');
INSERT INTO shop.orders (customer_id, total_amount, status) VALUES (1, 10, 'lost');
