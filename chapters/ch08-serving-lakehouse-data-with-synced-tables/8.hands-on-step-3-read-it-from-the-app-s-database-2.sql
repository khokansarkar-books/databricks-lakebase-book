-- Mastering Databricks Lakebase, January 2027 edition
-- Chapter 8 hands-on, Step 3: Read it from the app's database
-- As printed in the book. See ERRATA.md for corrections.

UPDATE serving.customer_scores_synced SET loyalty_tier = 'gold' WHERE customer_id = 1;
