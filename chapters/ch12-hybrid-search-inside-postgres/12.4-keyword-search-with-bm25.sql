-- Mastering Databricks Lakebase, January 2027 edition
-- Section 12.4 Keyword search with BM25
-- As printed in the book. See ERRATA.md for corrections.

ALTER TABLE support.articles
    ADD COLUMN body_tsv TSVECTOR
    GENERATED ALWAYS AS (to_tsvector('english', title || ' ' || body)) STORED;

-- Load the data first: BM25 statistics are computed when the index is built
CREATE INDEX articles_body_bm25
    ON support.articles USING lakebase_bm25 (body_tsv);

SELECT article_id, title,
       body_tsv <@> to_bm25query(to_tsvector('english', 'refund damaged parcel'),
                                 'articles_body_bm25') AS score
FROM   support.articles
ORDER  BY score                -- lower score = more relevant
LIMIT  5;
