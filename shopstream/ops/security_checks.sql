-- Chapter 13, hands-on Steps 1 and 2: who can log in, and who has which privileges.
SELECT rolname, rolcanlogin, rolsuper
FROM   pg_roles
WHERE  rolcanlogin
ORDER  BY rolname;

SELECT * FROM databricks_list_roles;     -- roles tied to Databricks identities

SELECT grantee, table_schema, table_name, string_agg(privilege_type, ', ') AS privileges
FROM   information_schema.role_table_grants
WHERE  table_schema IN ('shop', 'agent', 'serving')
  AND  grantee NOT IN ('databricks_superuser')
GROUP  BY grantee, table_schema, table_name
ORDER  BY grantee, table_schema, table_name;
