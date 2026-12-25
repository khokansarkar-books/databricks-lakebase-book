-- Section 12.3: the five articles closest in meaning to the query embedding
SELECT article_id, title
FROM   support.articles
ORDER  BY embedding <=> %(q_embedding)s
LIMIT  5;
