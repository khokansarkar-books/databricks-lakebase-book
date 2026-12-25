# Mastering Databricks Lakebase, January 2027 edition
# Section 10.5 Building the app, "db.py: the connection pool"
# As printed in the book. See ERRATA.md for corrections.

import os
import psycopg
from psycopg_pool import ConnectionPool
from databricks.sdk import WorkspaceClient

w = WorkspaceClient()                       # app identity when deployed, you when local
ENDPOINT = os.environ["LAKEBASE_ENDPOINT"]

class OAuthConnection(psycopg.Connection):
    @classmethod
    def connect(cls, conninfo="", **kwargs):
        kwargs["password"] = w.postgres.generate_database_credential(endpoint=ENDPOINT).token
        return super().connect(conninfo, **kwargs)

pool = ConnectionPool(
    conninfo="sslmode=require",              # host, db, user and port come from PG* variables
    connection_class=OAuthConnection,
    min_size=1, max_size=10,
    max_lifetime=45 * 60,
    open=True,
)
