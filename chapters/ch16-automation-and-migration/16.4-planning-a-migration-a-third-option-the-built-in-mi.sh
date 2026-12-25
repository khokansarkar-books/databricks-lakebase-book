# Mastering Databricks Lakebase, January 2027 edition
# Section 16.4 Planning a migration, "A third option: the built-in migration (Beta)"
# As printed in the book. See ERRATA.md for corrections.

databricks postgres create-migration orders-move --json '{
  "source_connection": "rds_orders",
  "migration_type": "MIGRATION_TYPE_ONE_TIME_COPY",
  "database_mappings": [{"source_database": "orders"}]
}'
