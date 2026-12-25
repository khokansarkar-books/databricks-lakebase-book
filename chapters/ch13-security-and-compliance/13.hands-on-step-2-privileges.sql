-- Mastering Databricks Lakebase, January 2027 edition
-- Chapter 13 hands-on, Step 2: Privileges
-- As printed in the book. See ERRATA.md for corrections.

SELECT grantee, table_schema, table_name, string_agg(privilege_type, ', ') AS privileges
FROM   information_schema.role_table_grants
WHERE  table_schema IN ('shop', 'agent', 'serving')
  AND  grantee NOT IN ('databricks_superuser')
GROUP  BY grantee, table_schema, table_name
ORDER  BY grantee, table_schema, table_name;
