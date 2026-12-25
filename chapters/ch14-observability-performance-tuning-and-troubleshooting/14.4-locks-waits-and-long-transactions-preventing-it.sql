-- Mastering Databricks Lakebase, January 2027 edition
-- Section 14.4 Locks, waits and long transactions, "Preventing it"
-- As printed in the book. See ERRATA.md for corrections.

ALTER ROLE loyalty_app SET idle_in_transaction_session_timeout = '30s';
ALTER ROLE loyalty_app SET statement_timeout = '5s';
ALTER ROLE loyalty_app SET lock_timeout = '2s';
