# Chapter 12, hands-on Step 2: load help articles with embeddings.
# Point LAKEBASE_ENDPOINT and PG* at the shopstream-search-lab project, and set EMBEDDING_ENDPOINT.
import json, os
from db import pool
from hybrid import embed

with open(os.path.join(os.path.dirname(__file__), "..", "data", "help_articles.json")) as f:
    articles = json.load(f)

with pool.connection() as conn:
    for a in articles:
        conn.execute(
            "INSERT INTO support.articles (title, body, embedding) VALUES (%s, %s, %s::vector)",
            (a["title"], a["body"], str(embed(a["title"] + "\n" + a["body"]))))
print(f"loaded {len(articles)} articles")
