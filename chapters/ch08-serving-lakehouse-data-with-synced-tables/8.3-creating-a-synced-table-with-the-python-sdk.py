# Mastering Databricks Lakebase, January 2027 edition
# Section 8.3 Creating a synced table, "With the Python SDK"
# As printed in the book. See ERRATA.md for corrections.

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
