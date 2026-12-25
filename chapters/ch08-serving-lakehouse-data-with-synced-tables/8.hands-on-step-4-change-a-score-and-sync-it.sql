-- Mastering Databricks Lakebase, January 2027 edition
-- Chapter 8 hands-on, Step 4: Change a score and sync it
-- As printed in the book. See ERRATA.md for corrections.

UPDATE main.shopstream_gold.customer_scores
SET    loyalty_tier = 'gold', updated_at = current_timestamp()
WHERE  customer_id = 42;
