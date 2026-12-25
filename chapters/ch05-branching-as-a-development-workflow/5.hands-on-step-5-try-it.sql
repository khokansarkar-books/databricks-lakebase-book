-- Mastering Databricks Lakebase, January 2027 edition
-- Chapter 5 hands-on, Step 5: Try it
-- As printed in the book. See ERRATA.md for corrections.

ALTER TABLE shop.customers
    ADD COLUMN IF NOT EXISTS marketing_opt_in BOOLEAN NOT NULL DEFAULT false;
