-- Section 13.7: Lakebase DDL in the audit log (run in a SQL warehouse).
-- Who created or dropped tables in Lakebase in the last 7 days?
SELECT event_time, user_identity.email, action_name, request_params
FROM   system.access.audit
WHERE  service_name = 'lakebase'
  AND  action_name LIKE 'ddl.%'
  AND  event_date >= current_date() - INTERVAL 7 DAYS
ORDER  BY event_time DESC;
