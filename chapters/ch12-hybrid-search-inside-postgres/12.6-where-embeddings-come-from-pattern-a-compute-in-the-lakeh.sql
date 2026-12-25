-- Mastering Databricks Lakebase, January 2027 edition
-- Section 12.6 Where embeddings come from, "Pattern A: compute in the lakehouse, sync to Lakebase"
-- As printed in the book. See ERRATA.md for corrections.

-- In the lakehouse: embed new or changed articles
CREATE OR REPLACE TABLE main.shopstream_gold.help_articles_embedded AS
SELECT article_id, title, body,
       ai_query('<embedding-endpoint>', title || '\n' || body) AS embedding
FROM   main.shopstream_gold.help_articles;
