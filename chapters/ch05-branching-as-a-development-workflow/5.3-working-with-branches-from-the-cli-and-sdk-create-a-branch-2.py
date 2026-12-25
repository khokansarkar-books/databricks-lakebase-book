# Mastering Databricks Lakebase, January 2027 edition
# Section 5.3 Working with branches from the CLI and SDK, "Create a branch"
# As printed in the book. See ERRATA.md for corrections.

from databricks.sdk import WorkspaceClient
from databricks.sdk.service.postgres import Branch, BranchSpec, Duration

w = WorkspaceClient()

branch = w.postgres.create_branch(
    parent="projects/shopstream",
    branch_id="dev-alice",
    branch=Branch(spec=BranchSpec(
        source_branch="projects/shopstream/branches/production",
        ttl=Duration(seconds=7 * 24 * 3600),      # 7 days
    )),
).wait()

print(branch.name, branch.status.expire_time)
