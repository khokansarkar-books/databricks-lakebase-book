-- Chapter 12, hands-on Steps 1 and 2, for the separate shopstream-search-lab project.
-- Enable Lakebase Search in the project's settings first (it restarts computes and cannot be undone).
CREATE EXTENSION IF NOT EXISTS lakebase_vector CASCADE;   -- CASCADE installs pgvector
CREATE EXTENSION IF NOT EXISTS lakebase_text;
CREATE SCHEMA IF NOT EXISTS support;

-- Section 12.3, without the REFERENCES shop.products clause: the lab project has no shop schema.
-- Set VECTOR(n) to your embedding model's output size.
CREATE TABLE support.articles (
    article_id  BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    title       TEXT NOT NULL,
    body        TEXT NOT NULL,
    product_id  BIGINT,
    embedding   VECTOR(1024)
);

-- Section 12.4: the BM25 input column
ALTER TABLE support.articles
    ADD COLUMN body_tsv TSVECTOR
    GENERATED ALWAYS AS (to_tsvector('english', title || ' ' || body)) STORED;
