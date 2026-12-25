# Mastering Databricks Lakebase, January 2027 edition
# Chapter 12 hands-on, Step 2: Create the table and load articles
# As printed in the book. See ERRATA.md for corrections.

from databricks.sdk import WorkspaceClient
from db import pool                                  # Chapter 10's pool, pointed at the lab project

w = WorkspaceClient()
EMBED = "<your embedding endpoint>"

def embed(text: str) -> list[float]:
    resp = w.serving_endpoints.query(name=EMBED, input=[text])
    return resp.data[0].embedding

articles = [
    ("Returning a damaged item", "If your parcel arrived damaged, start a return within 30 days ..."),
    ("Arlo lamp flickering", "A flickering Arlo lamp usually needs a new bulb or a firmer connection ..."),
    ("Loyalty points expiry", "Points expire 24 months after they were earned ..."),
    ("Changing a delivery address", "You can change the address until the order is packed ..."),
]

with pool.connection() as conn:
    for title, body in articles:
        conn.execute(
            "INSERT INTO support.articles (title, body, embedding) VALUES (%s, %s, %s::vector)",
            (title, body, str(embed(title + "\n" + body))))
