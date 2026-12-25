# Mastering Databricks Lakebase, January 2027 edition
# Section 8.3 Creating a synced table, "With the CLI"
# As printed in the book. See ERRATA.md for corrections.

databricks postgres create-synced-table shopstream_live.serving.customer_scores_synced \
  --json '{
    "spec": {
      "source_table_full_name": "main.shopstream_gold.customer_scores",
      "branch": "projects/shopstream/branches/production",
      "postgres_database": "databricks_postgres",
      "primary_key_columns": ["customer_id"],
      "scheduling_policy": "TRIGGERED",
      "create_database_objects_if_missing": true
    }
  }'
