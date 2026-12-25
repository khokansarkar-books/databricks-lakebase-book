-- Mastering Databricks Lakebase, January 2027 edition
-- Chapter 3 hands-on, Step 5: Add a teammate
-- As printed in the book. See ERRATA.md for corrections.

CREATE EXTENSION IF NOT EXISTS databricks_auth;
SELECT databricks_create_role('colleague@example.com', 'USER');
GRANT USAGE ON SCHEMA shop TO "colleague@example.com";
GRANT SELECT ON ALL TABLES IN SCHEMA shop TO "colleague@example.com";
