# Mastering Databricks Lakebase, January 2027 edition
# Appendix A, Python SDK
# As printed in the book. See ERRATA.md for corrections.

from databricks.sdk import WorkspaceClient
w = WorkspaceClient()

# One-hour OAuth token for a Postgres connection (Chapter 3)
token = w.postgres.generate_database_credential(endpoint=ENDPOINT).token
