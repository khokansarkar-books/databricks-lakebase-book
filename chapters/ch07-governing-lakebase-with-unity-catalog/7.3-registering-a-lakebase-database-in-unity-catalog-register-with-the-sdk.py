# Mastering Databricks Lakebase, January 2027 edition
# Section 7.3 Registering a Lakebase database in Unity Catalog, "Register with the SDK"
# As printed in the book. See ERRATA.md for corrections.

from databricks.sdk import WorkspaceClient
from databricks.sdk.service.postgres import Catalog, CatalogCatalogSpec

w = WorkspaceClient()

catalog = w.postgres.create_catalog(
    catalog_id="shopstream_live",
    catalog=Catalog(spec=CatalogCatalogSpec(
        postgres_database="databricks_postgres",
        branch="projects/shopstream/branches/production",
    )),
).wait()
