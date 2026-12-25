-- Mastering Databricks Lakebase, January 2027 edition
-- Chapter 5 hands-on, Step 1: Prepare a service principal
-- As printed in the book. See ERRATA.md for corrections.

SELECT databricks_create_role('<application-id>', 'SERVICE_PRINCIPAL');
GRANT ALL ON SCHEMA shop TO "<application-id>";
GRANT ALL ON ALL TABLES IN SCHEMA shop TO "<application-id>";
