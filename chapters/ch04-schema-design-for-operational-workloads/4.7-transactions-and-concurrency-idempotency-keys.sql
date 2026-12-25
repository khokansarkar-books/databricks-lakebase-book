-- Mastering Databricks Lakebase, January 2027 edition
-- Section 4.7 Transactions and concurrency, "Idempotency keys"
-- As printed in the book. See ERRATA.md for corrections.

ALTER TABLE shop.orders ADD COLUMN idempotency_key TEXT UNIQUE;

INSERT INTO shop.orders (customer_id, total_amount, idempotency_key)
VALUES (1042, 129.00, 'checkout-7f3a9c')
ON CONFLICT (idempotency_key) DO NOTHING
RETURNING order_id;                    -- no row back = already placed
