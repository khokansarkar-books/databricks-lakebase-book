# Mastering Databricks Lakebase, January 2027 edition
# Section 3.2 Creating a project three ways, "Option 2: the Python SDK"
# As printed in the book. See ERRATA.md for corrections.

from databricks.sdk import WorkspaceClient
from databricks.sdk.service.postgres import Project, ProjectSpec

w = WorkspaceClient()   # uses your CLI login or environment variables

operation = w.postgres.create_project(
    project_id="shopstream",
    project=Project(spec=ProjectSpec(display_name="ShopStream", pg_version=17)),
)
project = operation.wait()
print(project.name, project.status.pg_version)
