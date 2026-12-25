-- Mastering Databricks Lakebase, January 2027 edition
-- Section 14.3 Finding and explaining slow queries, "pg_stat_statements"
-- As printed in the book. See ERRATA.md for corrections.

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
