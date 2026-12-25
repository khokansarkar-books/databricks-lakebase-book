# Mastering Databricks Lakebase, January 2027 edition
# Chapter 3 hands-on, Step 4: Create the remaining tables
# As printed in the book. See ERRATA.md for corrections.

from db import pool

DDL = """
CREATE TABLE IF NOT EXISTS shop.loyalty_accounts (
    customer_id  BIGINT PRIMARY KEY REFERENCES shop.customers(customer_id),
    points       INTEGER NOT NULL DEFAULT 0 CHECK (points >= 0),
    updated_at   TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE TABLE IF NOT EXISTS shop.orders (
    order_id     BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    customer_id  BIGINT NOT NULL REFERENCES shop.customers(customer_id),
    status       TEXT NOT NULL DEFAULT 'placed',
    total_amount NUMERIC(10, 2) NOT NULL,
    placed_at    TIMESTAMPTZ NOT NULL DEFAULT now()
);

INSERT INTO shop.loyalty_accounts (customer_id, points)
SELECT customer_id, 1000 FROM shop.customers
ON CONFLICT (customer_id) DO NOTHING;
"""

with pool.connection() as conn:
    conn.execute(DDL)
    rows = conn.execute(
        "SELECT c.full_name, l.points "
        "FROM shop.customers c JOIN shop.loyalty_accounts l USING (customer_id) "
        "ORDER BY c.customer_id"
    ).fetchall()

for name, points in rows:
    print(f"{name:<15} {points:>6}")
