-- Mastering Databricks Lakebase, January 2027 edition
-- Section 5.6 Sensitive data in branches
-- As printed in the book. See ERRATA.md for corrections.

-- masking.sql, run on masked-base after every reset
UPDATE shop.customers
SET    email     = 'customer' || customer_id || '@example.com',
       full_name = 'Customer ' || customer_id;

UPDATE shop.orders
SET    idempotency_key = NULL;
