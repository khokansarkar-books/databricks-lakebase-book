# Section 7.3: register the production database in Unity Catalog as shopstream_live.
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

print(catalog.name)
