-- Mastering Databricks Lakebase, January 2027 edition
-- Section 14.4 Locks, waits and long transactions, "Ending a blocker"
-- As printed in the book. See ERRATA.md for corrections.

SELECT pg_cancel_backend(12345);     -- cancel the running query
SELECT pg_terminate_backend(12345);  -- end the whole session
