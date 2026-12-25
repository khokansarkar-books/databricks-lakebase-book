#!/usr/bin/env bash
# Section 16.4: the built-in migration (Beta). The target project needs Postgres 17 or later.
databricks postgres create-migration orders-move --json '{
  "source_connection": "rds_orders",
  "migration_type": "MIGRATION_TYPE_ONE_TIME_COPY",
  "database_mappings": [{"source_database": "orders"}]
}'
