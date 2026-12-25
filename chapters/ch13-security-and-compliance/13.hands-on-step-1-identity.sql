-- Mastering Databricks Lakebase, January 2027 edition
-- Chapter 13 hands-on, Step 1: Identity
-- As printed in the book. See ERRATA.md for corrections.

SELECT rolname, rolcanlogin, rolsuper
FROM   pg_roles
WHERE  rolcanlogin
ORDER  BY rolname;

SELECT * FROM databricks_list_roles;     -- roles tied to Databricks identities
