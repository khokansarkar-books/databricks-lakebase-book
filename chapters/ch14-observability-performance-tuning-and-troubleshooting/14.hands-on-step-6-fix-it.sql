-- Mastering Databricks Lakebase, January 2027 edition
-- Chapter 14 hands-on, Step 6: Fix it
-- As printed in the book. See ERRATA.md for corrections.

CREATE INDEX CONCURRENTLY orders_customer_created_idx
    ON shop.orders (customer_id, created_at DESC);
