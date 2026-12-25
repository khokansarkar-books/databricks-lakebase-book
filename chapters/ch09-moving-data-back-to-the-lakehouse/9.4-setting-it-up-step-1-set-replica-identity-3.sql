-- Mastering Databricks Lakebase, January 2027 edition
-- Section 9.4 Setting it up, "Step 1: Set replica identity"
-- As printed in the book. See ERRATA.md for corrections.

SELECT c.relname, c.relreplident
FROM   pg_class c JOIN pg_namespace n ON n.oid = c.relnamespace
WHERE  n.nspname = 'shop' AND c.relkind = 'r';     -- 'f' means FULL
