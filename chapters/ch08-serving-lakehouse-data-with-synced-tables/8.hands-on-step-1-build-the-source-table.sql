-- Mastering Databricks Lakebase, January 2027 edition
-- Chapter 8 hands-on, Step 1: Build the source table
-- As printed in the book. See ERRATA.md for corrections.

CREATE OR REPLACE TABLE main.shopstream_gold.customer_scores (
    customer_id  BIGINT NOT NULL,
    loyalty_tier STRING,
    churn_risk   DECIMAL(4, 3),
    updated_at   TIMESTAMP,
    CONSTRAINT customer_scores_pk PRIMARY KEY (customer_id)
)
TBLPROPERTIES (delta.enableChangeDataFeed = true);

INSERT INTO main.shopstream_gold.customer_scores
SELECT customer_id,
       CASE ltv_band WHEN 'high' THEN 'gold'
                     WHEN 'medium' THEN 'silver'
                     ELSE 'bronze' END,
       round(rand(), 3),           -- a stand-in for a real churn model
       current_timestamp()
FROM   main.shopstream_gold.customer_ltv;
