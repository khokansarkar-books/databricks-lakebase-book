-- Mastering Databricks Lakebase, January 2027 edition
-- Section 16.6 Migrating with logical replication, "Watch it"
-- As printed in the book. See ERRATA.md for corrections.

-- In Lakebase: lag and progress
SELECT subname, received_lsn, latest_end_lsn, latest_end_time
FROM   pg_catalog.pg_stat_subscription;

-- On the source: WAL held back by the slot
SELECT slot_name, active,
       pg_size_pretty(pg_wal_lsn_diff(pg_current_wal_lsn(), restart_lsn)) AS retained_wal
FROM   pg_replication_slots;
