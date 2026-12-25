#!/usr/bin/env bash
# Section 15.3: copy rows back from a branch restored to a point in time.
# RESTORED_URL and PROD_URL are connection strings for the restored branch and production.
# Corrected from the printed listing (see ERRATA.md): placed_at, and OVERRIDING SYSTEM VALUE
# because order_id is GENERATED ALWAYS AS IDENTITY.
set -euo pipefail
CUTOFF=${1:-'2026-11-23 09:14'}

psql "$RESTORED_URL" -c "\copy (SELECT * FROM shop.orders WHERE placed_at < '$CUTOFF') TO 'orders_lost.csv' CSV HEADER"

psql "$PROD_URL" <<'SQL'
CREATE TEMP TABLE orders_lost (LIKE shop.orders);
\copy orders_lost FROM 'orders_lost.csv' CSV HEADER
INSERT INTO shop.orders OVERRIDING SYSTEM VALUE
SELECT * FROM orders_lost ON CONFLICT (order_id) DO NOTHING;
SQL
