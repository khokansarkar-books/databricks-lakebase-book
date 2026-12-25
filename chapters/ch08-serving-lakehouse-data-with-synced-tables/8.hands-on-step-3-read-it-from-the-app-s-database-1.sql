-- Mastering Databricks Lakebase, January 2027 edition
-- Chapter 8 hands-on, Step 3: Read it from the app's database
-- As printed in the book. See ERRATA.md for corrections.

SELECT count(*) FROM serving.customer_scores_synced;

SELECT c.full_name, s.loyalty_tier, s.churn_risk, s.updated_at
FROM   shop.customers AS c
LEFT   JOIN serving.customer_scores_synced AS s USING (customer_id)
ORDER  BY s.churn_risk DESC NULLS LAST
LIMIT  10;
