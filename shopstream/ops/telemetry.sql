-- Section 14.2: telemetry in Unity Catalog. Column names are illustrative: run DESCRIBE first.
-- Peak connections per hour on Black Friday
SELECT date_trunc('hour', timestamp) AS hour,
       max(value)                    AS peak_connections
FROM   ops.lakebase_telemetry.compute_gauges
WHERE  metric_name = 'connections'
  AND  timestamp >= '2026-11-27'
GROUP  BY 1
ORDER  BY 1;

-- Errors in the Postgres log in the last hour
SELECT timestamp, error_severity, message
FROM   ops.lakebase_telemetry.postgres_logs
WHERE  error_severity IN ('ERROR', 'FATAL')
  AND  timestamp >= current_timestamp() - INTERVAL 1 HOUR
ORDER  BY timestamp DESC;
