-- Mastering Databricks Lakebase, January 2027 edition
-- Section 3.4 Roles and authentication, "Creating OAuth roles with SQL"
-- As printed in the book. See ERRATA.md for corrections.

GRANT USAGE ON SCHEMA shop TO "liam@shopstream.example";
GRANT SELECT ON ALL TABLES IN SCHEMA shop TO "liam@shopstream.example";
