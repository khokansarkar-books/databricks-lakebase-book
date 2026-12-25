-- Mastering Databricks Lakebase, January 2027 edition
-- Chapter 4 hands-on, Step 2: Rebuild the schema
-- As printed in the book. See ERRATA.md for corrections.

DROP SCHEMA IF EXISTS shop CASCADE;
CREATE SCHEMA shop;

CREATE TABLE shop.customers (
    customer_id  BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    email        TEXT NOT NULL UNIQUE CHECK (email = lower(email)),
    full_name    TEXT NOT NULL,
    loyalty_tier TEXT NOT NULL DEFAULT 'bronze'
                 CHECK (loyalty_tier IN ('bronze', 'silver', 'gold')),
    created_at   TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE TABLE shop.loyalty_accounts (
    customer_id BIGINT PRIMARY KEY REFERENCES shop.customers ON DELETE CASCADE,
    points      INTEGER NOT NULL DEFAULT 0 CHECK (points >= 0),
    updated_at  TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE TABLE shop.loyalty_ledger (
    entry_id    BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    customer_id BIGINT NOT NULL REFERENCES shop.customers ON DELETE CASCADE,
    delta       INTEGER NOT NULL CHECK (delta <> 0),
    reason      TEXT NOT NULL,
    created_at  TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE TABLE shop.products (
    product_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    sku        TEXT NOT NULL UNIQUE,
    name       TEXT NOT NULL,
    price      NUMERIC(10, 2) NOT NULL CHECK (price >= 0),
    attributes JSONB NOT NULL DEFAULT '{}'::jsonb
);

CREATE TABLE shop.orders (
    order_id        BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    public_id       UUID NOT NULL DEFAULT uuidv7() UNIQUE,
    customer_id     BIGINT NOT NULL REFERENCES shop.customers,
    status          TEXT NOT NULL DEFAULT 'placed'
                    CHECK (status IN ('placed','paid','shipped','delivered','cancelled')),
    total_amount    NUMERIC(10, 2) NOT NULL CHECK (total_amount >= 0),
    idempotency_key TEXT UNIQUE,
    placed_at       TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE TABLE shop.order_items (
    order_id   BIGINT NOT NULL REFERENCES shop.orders ON DELETE CASCADE,
    line_no    SMALLINT NOT NULL,
    product_id BIGINT NOT NULL REFERENCES shop.products,
    quantity   INTEGER NOT NULL CHECK (quantity > 0),
    unit_price NUMERIC(10, 2) NOT NULL CHECK (unit_price >= 0),
    PRIMARY KEY (order_id, line_no)
);

-- Indexes for foreign keys and access patterns
CREATE INDEX loyalty_ledger_customer ON shop.loyalty_ledger (customer_id);
CREATE INDEX order_items_product     ON shop.order_items (product_id);
CREATE INDEX products_attributes_gin ON shop.products USING GIN (attributes jsonb_path_ops);
CREATE INDEX orders_paid_queue       ON shop.orders (placed_at) WHERE status = 'paid';   -- A5
-- The A2 index is added in Step 4, after you have seen the plan without it.
