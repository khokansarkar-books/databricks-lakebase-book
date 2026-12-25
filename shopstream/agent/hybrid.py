# Sections 12.5 and 12.6: the hybrid query (reciprocal rank fusion of vector and BM25 ranks)
# and the embedding helper from the hands-on.
import os
from databricks.sdk import WorkspaceClient

EMBED = os.environ.get("EMBEDDING_ENDPOINT", "<your embedding endpoint>")
_w = None


def embed(text: str) -> list[float]:
    global _w
    _w = _w or WorkspaceClient()
    resp = _w.serving_endpoints.query(name=EMBED, input=[text])
    return resp.data[0].embedding


HYBRID_SQL = open(os.path.join(os.path.dirname(__file__), "..", "search", "queries", "hybrid.sql")).read()
