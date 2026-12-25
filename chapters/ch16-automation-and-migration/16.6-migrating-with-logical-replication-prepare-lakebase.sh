# Mastering Databricks Lakebase, January 2027 edition
# Section 16.6 Migrating with logical replication, "Prepare Lakebase"
# As printed in the book. See ERRATA.md for corrections.

pg_dump "$SOURCE_URL" --schema-only --schema=shop --no-owner --no-privileges \
  | psql "$LAKEBASE_URL"
