# Mastering Databricks Lakebase, January 2027 edition
# Appendix A, Connecting
# As printed in the book. See ERRATA.md for corrections.

import psycopg
from databricks.sdk import WorkspaceClient

w = WorkspaceClient()
token = w.postgres.generate_database_credential(endpoint=ENDPOINT).token

with psycopg.connect(host=HOST, dbname="databricks_postgres",
                     user="you@company.com", password=token,
                     sslmode="require") as conn:
    print(conn.execute("SELECT version()").fetchone())
