-- Mastering Databricks Lakebase, January 2027 edition
-- Section 14.4 Locks, waits and long transactions, "What is running now"
-- As printed in the book. See ERRATA.md for corrections.

SELECT pid, usename, state, wait_event_type, wait_event,
       now() - xact_start  AS xact_age,
       now() - query_start AS query_age,
       left(query, 80)     AS query
FROM   pg_stat_activity
WHERE  state <> 'idle'
ORDER  BY xact_start NULLS LAST;
