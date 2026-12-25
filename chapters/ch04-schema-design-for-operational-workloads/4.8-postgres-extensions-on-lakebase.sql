-- Mastering Databricks Lakebase, January 2027 edition
-- Section 4.8 Postgres extensions on Lakebase
-- As printed in the book. See ERRATA.md for corrections.

-- Everything this database could install
SELECT name, default_version FROM pg_available_extensions ORDER BY name;

-- What is installed now
SELECT extname, extversion FROM pg_extension;

-- Install safely, with dependencies
CREATE EXTENSION IF NOT EXISTS pg_trgm;
CREATE EXTENSION IF NOT EXISTS postgis_topology CASCADE;
