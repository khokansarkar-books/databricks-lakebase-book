# Chapter 12, hands-on Step 4: compare vector, keyword and hybrid search for one question.
#   python search.py "my light keeps blinking"
import os, sys
from db import pool
from hybrid import embed, HYBRID_SQL

q = sys.argv[1] if len(sys.argv) > 1 else "my light keeps blinking"
params = {"q_text": q, "q_embedding": str(embed(q))}
here = os.path.dirname(__file__)
with pool.connection() as conn:
    for name in ("vector", "bm25", "hybrid"):
        sql = open(os.path.join(here, "queries", f"{name}.sql")).read()
        print(f"--- {name}")
        for row in conn.execute(sql, params).fetchall():
            print("  ", row)
