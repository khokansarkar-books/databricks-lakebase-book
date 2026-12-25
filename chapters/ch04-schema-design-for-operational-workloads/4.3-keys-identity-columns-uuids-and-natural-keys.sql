-- Mastering Databricks Lakebase, January 2027 edition
-- Section 4.3 Keys: identity columns, UUIDs and natural keys
-- As printed in the book. See ERRATA.md for corrections.

CREATE TABLE shop.orders (
    order_id    BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    public_id   UUID NOT NULL DEFAULT uuidv7() UNIQUE,   -- Postgres 18
    customer_id BIGINT NOT NULL REFERENCES shop.customers (customer_id),
    ...
);
