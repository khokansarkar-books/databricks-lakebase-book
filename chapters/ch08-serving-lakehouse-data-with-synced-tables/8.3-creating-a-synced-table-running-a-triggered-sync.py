# Mastering Databricks Lakebase, January 2027 edition
# Section 8.3 Creating a synced table, "Running a Triggered sync"
# As printed in the book. See ERRATA.md for corrections.

table = w.postgres.get_synced_table("synced_tables/shopstream_live.serving.customer_scores_synced")
w.pipelines.start_update(pipeline_id=table.status.pipeline_id)
