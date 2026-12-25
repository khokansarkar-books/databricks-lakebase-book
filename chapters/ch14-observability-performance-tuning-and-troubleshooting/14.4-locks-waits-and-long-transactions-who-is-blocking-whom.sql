-- Mastering Databricks Lakebase, January 2027 edition
-- Section 14.4 Locks, waits and long transactions, "Who is blocking whom"
-- As printed in the book. See ERRATA.md for corrections.

SELECT blocked.pid                 AS blocked_pid,
       left(blocked.query, 60)     AS blocked_query,
       blocker.pid                 AS blocker_pid,
       blocker.state               AS blocker_state,
       now() - blocker.xact_start  AS blocker_xact_age,
       left(blocker.query, 60)     AS blocker_query
FROM   pg_stat_activity blocked
JOIN   LATERAL unnest(pg_blocking_pids(blocked.pid)) AS b(pid) ON true
JOIN   pg_stat_activity blocker ON blocker.pid = b.pid;
