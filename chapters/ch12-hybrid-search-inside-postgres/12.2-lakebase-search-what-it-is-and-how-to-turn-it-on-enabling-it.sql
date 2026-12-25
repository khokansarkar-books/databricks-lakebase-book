-- Mastering Databricks Lakebase, January 2027 edition
-- Section 12.2 Lakebase Search: what it is and how to turn it on, "Enabling it"
-- As printed in the book. See ERRATA.md for corrections.

CREATE EXTENSION IF NOT EXISTS lakebase_vector CASCADE;   -- CASCADE installs pgvector
CREATE EXTENSION IF NOT EXISTS lakebase_text;
