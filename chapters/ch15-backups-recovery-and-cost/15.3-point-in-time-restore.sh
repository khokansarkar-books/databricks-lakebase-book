# Mastering Databricks Lakebase, January 2027 edition
# Section 15.3 Point-in-time restore
# As printed in the book. See ERRATA.md for corrections.

# Export the lost rows from the restored branch
psql "$RESTORED_URL" -c "\copy (SELECT * FROM shop.orders WHERE placed_at < '2026-11-23 09:14') TO 'orders_lost.csv' CSV HEADER"

# Load them into a staging table on production, then insert what is missing
psql "$PROD_URL" <<'SQL'
CREATE TEMP TABLE orders_lost (LIKE shop.orders);
\copy orders_lost FROM 'orders_lost.csv' CSV HEADER
INSERT INTO shop.orders OVERRIDING SYSTEM VALUE SELECT * FROM orders_lost ON CONFLICT (order_id) DO NOTHING;
SQL
