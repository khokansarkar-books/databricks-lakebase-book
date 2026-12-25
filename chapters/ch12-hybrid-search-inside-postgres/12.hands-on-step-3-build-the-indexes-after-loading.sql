-- Mastering Databricks Lakebase, January 2027 edition
-- Chapter 12 hands-on, Step 3: Build the indexes after loading
-- As printed in the book. See ERRATA.md for corrections.

CREATE INDEX articles_embedding_ann ON support.articles USING lakebase_ann (embedding vector_cosine_ops);
CREATE INDEX articles_body_bm25     ON support.articles USING lakebase_bm25 (body_tsv);
