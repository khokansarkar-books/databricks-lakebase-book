-- Section 10.5: who made each ledger entry, and one redemption per request ID
ALTER TABLE shop.loyalty_ledger ADD COLUMN IF NOT EXISTS acted_by TEXT;
CREATE UNIQUE INDEX IF NOT EXISTS loyalty_ledger_reason_uq
    ON shop.loyalty_ledger (reason) WHERE reason LIKE 'redeem:%';
