-- Section 12.4: keyword search with BM25 (lower score = more relevant)
SELECT article_id, title,
       body_tsv <@> to_bm25query(to_tsvector('english', %(q_text)s),
                                 'articles_body_bm25') AS score
FROM   support.articles
ORDER  BY score
LIMIT  5;
