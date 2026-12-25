-- Mastering Databricks Lakebase, January 2027 edition
-- Section 2.3 Following a write and a read, "The write path"
-- As printed in the book. See ERRATA.md for corrections.

UPDATE shop.loyalty_accounts
SET    points = points - 500
WHERE  customer_id = 1042;
