-- Mastering Databricks Lakebase, January 2027 edition
-- Chapter 14 hands-on, Step 6: Fix it
-- As printed in the book. See ERRATA.md for corrections.

CREATE INDEX CONCURRENTLY orders_customer_recent
    ON shop.orders (customer_id, placed_at DESC)
    INCLUDE (public_id, status, total_amount);
