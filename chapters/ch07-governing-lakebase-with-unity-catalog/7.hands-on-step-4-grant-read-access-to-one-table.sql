-- Mastering Databricks Lakebase, January 2027 edition
-- Chapter 7 hands-on, Step 4: Grant read access to one table
-- As printed in the book. See ERRATA.md for corrections.

GRANT USE CATALOG ON CATALOG shopstream_live          TO `shopstream-analysts`;
GRANT USE SCHEMA  ON SCHEMA  shopstream_live.shop     TO `shopstream-analysts`;
GRANT SELECT      ON TABLE   shopstream_live.shop.orders TO `shopstream-analysts`;
