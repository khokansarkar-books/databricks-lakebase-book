-- Mastering Databricks Lakebase, January 2027 edition
-- Chapter 10 hands-on, Step 5: Tighten permissions
-- As printed in the book. See ERRATA.md for corrections.

REVOKE CREATE ON DATABASE databricks_postgres FROM "<app-client-id>";
