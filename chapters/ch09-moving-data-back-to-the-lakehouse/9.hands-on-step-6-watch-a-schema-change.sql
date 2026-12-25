-- Mastering Databricks Lakebase, January 2027 edition
-- Chapter 9 hands-on, Step 6: Watch a schema change
-- As printed in the book. See ERRATA.md for corrections.

ALTER TABLE shop.orders ADD COLUMN channel TEXT;
