-- Mastering Databricks Lakebase, January 2027 edition
-- Chapter 2 hands-on, Step 4: Prove the branches are isolated
-- As printed in the book. See ERRATA.md for corrections.

DELETE FROM shop.customers WHERE email = 'mei@example.com';
SELECT count(*) FROM shop.customers;   -- 2 on the branch
