# Section 8.3: serve main.shopstream_gold.customer_scores to the app as a Triggered synced table,
# then start one sync. Run 02_customer_scores.sql and register_catalog.py first.
from databricks.sdk import WorkspaceClient
from databricks.sdk.service.postgres import (
    SyncedTable,
    SyncedTableSyncedTableSpec,
    SyncedTableSyncedTableSpecSyncedTableSchedulingPolicy as Policy,
)

w = WorkspaceClient()

synced = w.postgres.create_synced_table(
    synced_table_id="shopstream_live.serving.customer_scores_synced",
    synced_table=SyncedTable(spec=SyncedTableSyncedTableSpec(
        source_table_full_name="main.shopstream_gold.customer_scores",
        branch="projects/shopstream/branches/production",
        postgres_database="databricks_postgres",
        primary_key_columns=["customer_id"],
        scheduling_policy=Policy.TRIGGERED,
        create_database_objects_if_missing=True,
    )),
).wait()

print(synced.name)

# Running a Triggered sync
table = w.postgres.get_synced_table("synced_tables/shopstream_live.serving.customer_scores_synced")
w.pipelines.start_update(pipeline_id=table.status.pipeline_id)
