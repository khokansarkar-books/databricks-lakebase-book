-- Mastering Databricks Lakebase, January 2027 edition
-- Chapter 12 hands-on, Step 1: Enable search and install the extensions
-- As printed in the book. See ERRATA.md for corrections.

CREATE EXTENSION IF NOT EXISTS lakebase_vector CASCADE;
CREATE EXTENSION IF NOT EXISTS lakebase_text;
CREATE SCHEMA support;
