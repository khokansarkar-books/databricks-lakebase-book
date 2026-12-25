-- Mastering Databricks Lakebase, January 2027 edition
-- Section 9.4 Setting it up, "Step 1: Set replica identity"
-- As printed in the book. See ERRATA.md for corrections.

ALTER TABLE shop.orders REPLICA IDENTITY FULL;
