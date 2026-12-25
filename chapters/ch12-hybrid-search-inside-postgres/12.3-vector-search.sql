-- Mastering Databricks Lakebase, January 2027 edition
-- Section 12.3 Vector search
-- As printed in the book. See ERRATA.md for corrections.

CREATE TABLE support.articles (
    article_id  BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    title       TEXT NOT NULL,
    body        TEXT NOT NULL,
    product_id  BIGINT REFERENCES shop.products,
    embedding   VECTOR(1024)                -- must match the model's output size
);

CREATE INDEX articles_embedding_ann
    ON support.articles USING lakebase_ann (embedding vector_cosine_ops);

-- The five articles closest in meaning to the query embedding
SELECT article_id, title
FROM   support.articles
ORDER  BY embedding <=> %(query_embedding)s
LIMIT  5;
