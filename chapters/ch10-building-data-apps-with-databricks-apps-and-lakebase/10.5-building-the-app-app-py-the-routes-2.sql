-- Mastering Databricks Lakebase, January 2027 edition
-- Section 10.5 Building the app, "app.py: the routes"
-- As printed in the book. See ERRATA.md for corrections.

ALTER TABLE shop.loyalty_ledger ADD COLUMN IF NOT EXISTS acted_by TEXT;
CREATE UNIQUE INDEX IF NOT EXISTS loyalty_ledger_reason_uq
    ON shop.loyalty_ledger (reason) WHERE reason LIKE 'redeem:%';
