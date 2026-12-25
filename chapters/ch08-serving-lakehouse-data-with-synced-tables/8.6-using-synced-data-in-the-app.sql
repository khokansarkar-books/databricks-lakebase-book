-- Mastering Databricks Lakebase, January 2027 edition
-- Section 8.6 Using synced data in the app
-- As printed in the book. See ERRATA.md for corrections.

-- Show a customer their tier and churn-save offer at sign-in
SELECT c.full_name,
       l.points,
       s.loyalty_tier,
       s.churn_risk
FROM   shop.customers                   AS c
JOIN   shop.loyalty_accounts            AS l USING (customer_id)
LEFT   JOIN serving.customer_scores_synced AS s USING (customer_id)
WHERE  c.email = 'asha@example.com';
