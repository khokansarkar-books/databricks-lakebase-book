-- Chapter 12, hands-on Step 3: build the indexes after loading (BM25 statistics are computed at build time)
CREATE INDEX articles_embedding_ann ON support.articles USING lakebase_ann (embedding vector_cosine_ops);
CREATE INDEX articles_body_bm25     ON support.articles USING lakebase_bm25 (body_tsv);
