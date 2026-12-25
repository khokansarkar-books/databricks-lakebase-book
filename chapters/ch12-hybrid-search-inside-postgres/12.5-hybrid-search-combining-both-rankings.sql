-- Mastering Databricks Lakebase, January 2027 edition
-- Section 12.5 Hybrid search: combining both rankings
-- As printed in the book. See ERRATA.md for corrections.

WITH vec AS (
    SELECT article_id,
           row_number() OVER (ORDER BY embedding <=> %(q_embedding)s) AS rank
    FROM   support.articles
    ORDER  BY embedding <=> %(q_embedding)s
    LIMIT  40
),
kw AS (
    SELECT article_id,
           row_number() OVER (
             ORDER BY body_tsv <@> to_bm25query(to_tsvector('english', %(q_text)s),
                                                'articles_body_bm25')) AS rank
    FROM   support.articles
    ORDER  BY body_tsv <@> to_bm25query(to_tsvector('english', %(q_text)s),
                                        'articles_body_bm25')
    LIMIT  40
)
SELECT a.article_id, a.title,
       COALESCE(1.0 / (60 + vec.rank), 0) + COALESCE(1.0 / (60 + kw.rank), 0) AS rrf_score
FROM   vec
FULL   JOIN kw USING (article_id)
JOIN   support.articles a USING (article_id)
ORDER  BY rrf_score DESC, a.article_id
LIMIT  5;
