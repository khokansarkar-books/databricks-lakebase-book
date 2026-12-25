# Mastering Databricks Lakebase, January 2027 edition
# Chapter 12 hands-on, Step 5: Give the agent a search tool
# As printed in the book. See ERRATA.md for corrections.

@tool
def search_help(question: str) -> list:
    """Search ShopStream help articles. Use before answering how-to questions."""
    with pool.connection() as conn:
        return conn.execute(HYBRID_SQL, {"q_text": question,
                                         "q_embedding": str(embed(question))}).fetchall()
