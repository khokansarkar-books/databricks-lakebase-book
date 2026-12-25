-- Mastering Databricks Lakebase, January 2027 edition
-- Section 13.6 Protecting sensitive data inside the database, "Column-level encryption"
-- As printed in the book. See ERRATA.md for corrections.

CREATE EXTENSION IF NOT EXISTS pgcrypto;

ALTER TABLE shop.customers ADD COLUMN birth_date_enc BYTEA;

-- The app passes the key as a parameter; it is never stored in Postgres
UPDATE shop.customers
SET    birth_date_enc = pgp_sym_encrypt('1990-04-12', %(key)s)
WHERE  customer_id = 42;
