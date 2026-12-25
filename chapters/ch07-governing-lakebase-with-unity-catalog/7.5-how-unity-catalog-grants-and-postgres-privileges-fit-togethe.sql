-- Mastering Databricks Lakebase, January 2027 edition
-- Section 7.5 How Unity Catalog grants and Postgres privileges fit together
-- As printed in the book. See ERRATA.md for corrections.

GRANT USE CATALOG ON CATALOG shopstream_live TO `shopstream-analysts`;
GRANT USE SCHEMA  ON SCHEMA  shopstream_live.shop TO `shopstream-analysts`;
GRANT SELECT      ON TABLE   shopstream_live.shop.orders TO `shopstream-analysts`;
