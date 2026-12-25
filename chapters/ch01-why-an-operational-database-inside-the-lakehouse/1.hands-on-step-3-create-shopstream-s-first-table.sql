-- Mastering Databricks Lakebase, January 2027 edition
-- Chapter 1 hands-on, Step 3: Create ShopStream's first table
-- As printed in the book. See ERRATA.md for corrections.

CREATE SCHEMA shop;

CREATE TABLE shop.customers (
    customer_id   BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    email         TEXT NOT NULL UNIQUE,
    full_name     TEXT NOT NULL,
    loyalty_tier  TEXT NOT NULL DEFAULT 'bronze',
    created_at    TIMESTAMPTZ NOT NULL DEFAULT now()
);

INSERT INTO shop.customers (email, full_name, loyalty_tier)
VALUES ('asha@example.com',  'Asha Rao',     'gold'),
       ('liam@example.com',  'Liam Murphy',  'silver'),
       ('mei@example.com',   'Mei Chen',     'bronze');

SELECT customer_id, full_name, loyalty_tier
FROM shop.customers
ORDER BY customer_id;
