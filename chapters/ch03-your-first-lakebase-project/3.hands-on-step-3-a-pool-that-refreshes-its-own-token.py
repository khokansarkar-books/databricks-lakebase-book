# Mastering Databricks Lakebase, January 2027 edition
# Chapter 3 hands-on, Step 3: A pool that refreshes its own tokens
# As printed in the book. See ERRATA.md for corrections.

import os
import psycopg
from psycopg_pool import ConnectionPool
from databricks.sdk import WorkspaceClient

w = WorkspaceClient()
ENDPOINT = os.environ["ENDPOINT_NAME"]


class OAuthConnection(psycopg.Connection):
    """Fetch a fresh Lakebase OAuth token for each new connection."""

    @classmethod
    def connect(cls, conninfo="", **kwargs):
        credential = w.postgres.generate_database_credential(endpoint=ENDPOINT)
        kwargs["password"] = credential.token
        return super().connect(conninfo, **kwargs)


pool = ConnectionPool(
    conninfo=(
        f"host={os.environ['PGHOST']} "
        f"dbname={os.environ['PGDATABASE']} "
        f"user={os.environ['PGUSER']} "
        "sslmode=require"
    ),
    connection_class=OAuthConnection,
    min_size=1,
    max_size=5,
    max_lifetime=45 * 60,   # recycle connections before the hour is up
    open=True,
)
