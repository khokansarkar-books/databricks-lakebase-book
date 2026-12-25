# Section 10.5: a connection pool that fetches a fresh Lakebase OAuth token
# for every new connection.
#
# One addition to the printed listing (see ERRATA.md): when LAKEBASE_ENDPOINT is not set,
# the pool connects with plain PG* variables or DATABASE_URL, so the tests can run
# against a local Postgres without a Databricks workspace.
import os
import psycopg
from psycopg_pool import ConnectionPool

ENDPOINT = os.environ.get("LAKEBASE_ENDPOINT")
_w = None


def _workspace():
    global _w
    if _w is None:
        from databricks.sdk import WorkspaceClient
        _w = WorkspaceClient()                  # app identity when deployed, you when local
    return _w


class OAuthConnection(psycopg.Connection):
    @classmethod
    def connect(cls, conninfo="", **kwargs):
        kwargs["password"] = _workspace().postgres.generate_database_credential(
            endpoint=ENDPOINT).token
        return super().connect(conninfo, **kwargs)


if ENDPOINT:
    conninfo, connection_class = "sslmode=require", OAuthConnection   # host, db, user from PG*
else:
    conninfo, connection_class = os.environ.get("DATABASE_URL", ""), psycopg.Connection

pool = ConnectionPool(
    conninfo=conninfo,
    connection_class=connection_class,
    min_size=1, max_size=10,
    max_lifetime=45 * 60,
    open=True,
)
