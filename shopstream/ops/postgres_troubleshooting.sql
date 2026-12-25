-- Chapter 14: monitoring and troubleshooting queries for Postgres (run in Lakebase).
-- Column names follow the ShopStream schema (total_amount, placed_at); see ERRATA.md.

CREATE EXTENSION IF NOT EXISTS pg_stat_statements;

-- Top 10 queries by total time
SELECT round(total_exec_time::numeric, 0)               AS total_ms,
       calls,
       round(mean_exec_time::numeric, 2)                AS mean_ms,
       round(100 * shared_blks_hit::numeric
             / nullif(shared_blks_hit + shared_blks_read, 0), 1) AS hit_pct,
       left(query, 80)                                  AS query
FROM   pg_stat_statements
ORDER  BY total_exec_time DESC
LIMIT  10;

-- Section 14.3: explain the order-history query
EXPLAIN (ANALYZE, BUFFERS)
SELECT o.order_id, o.total_amount
FROM   shop.orders o
WHERE  o.customer_id = 42
ORDER  BY o.placed_at DESC
LIMIT  20;

-- Section 14.4: what is running now
SELECT pid, usename, state, wait_event_type, wait_event,
       now() - xact_start  AS xact_age,
       now() - query_start AS query_age,
       left(query, 80)     AS query
FROM   pg_stat_activity
WHERE  state <> 'idle'
ORDER  BY xact_start NULLS LAST;

-- Section 14.4: who is blocking whom
SELECT blocked.pid                 AS blocked_pid,
       left(blocked.query, 60)     AS blocked_query,
       blocker.pid                 AS blocker_pid,
       blocker.state               AS blocker_state,
       now() - blocker.xact_start  AS blocker_xact_age,
       left(blocker.query, 60)     AS blocker_query
FROM   pg_stat_activity blocked
JOIN   LATERAL unnest(pg_blocking_pids(blocked.pid)) AS b(pid) ON true
JOIN   pg_stat_activity blocker ON blocker.pid = b.pid;
