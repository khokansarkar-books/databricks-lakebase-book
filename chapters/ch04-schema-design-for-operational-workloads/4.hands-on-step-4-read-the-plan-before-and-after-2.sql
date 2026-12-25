-- Mastering Databricks Lakebase, January 2027 edition
-- Chapter 4 hands-on, Step 4: Read the plan before and after
-- As printed in the book. See ERRATA.md for corrections.

CREATE INDEX orders_customer_recent
    ON shop.orders (customer_id, placed_at DESC)
    INCLUDE (public_id, status, total_amount);
