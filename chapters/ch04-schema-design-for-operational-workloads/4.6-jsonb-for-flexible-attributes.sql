-- Mastering Databricks Lakebase, January 2027 edition
-- Section 4.6 JSONB for flexible attributes
-- As printed in the book. See ERRATA.md for corrections.

CREATE TABLE shop.products (
    product_id  BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    sku         TEXT NOT NULL UNIQUE,
    name        TEXT NOT NULL,
    price       NUMERIC(10, 2) NOT NULL CHECK (price >= 0),
    attributes  JSONB NOT NULL DEFAULT '{}'::jsonb
);

CREATE INDEX products_attributes_gin
    ON shop.products USING GIN (attributes jsonb_path_ops);

-- A6: blue velvet products
SELECT sku, name, price
FROM   shop.products
WHERE  attributes @> '{"colour": "blue", "material": "velvet"}';
