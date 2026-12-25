-- Mastering Databricks Lakebase, January 2027 edition
-- Chapter 2 hands-on, Step 2: Watch the LSN advance
-- As printed in the book. See ERRATA.md for corrections.

SELECT pg_current_wal_lsn() AS lsn_before;

UPDATE shop.customers
SET    loyalty_tier = 'gold'
WHERE  email = 'liam@example.com';

SELECT pg_current_wal_lsn() AS lsn_after;
