-- Mastering Databricks Lakebase, January 2027 edition
-- Section 4.7 Transactions and concurrency, "Redeeming points safely (A4)"
-- As printed in the book. See ERRATA.md for corrections.

BEGIN;

UPDATE shop.loyalty_accounts
SET    points = points - 500, updated_at = now()
WHERE  customer_id = 1042
  AND  points >= 500
RETURNING points;                      -- no row back = not enough points

INSERT INTO shop.loyalty_ledger (customer_id, delta, reason)
VALUES (1042, -500, 'redeem:order:81723');

COMMIT;
