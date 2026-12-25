# Mastering Databricks Lakebase, January 2027 edition
# Chapter 5 hands-on, Step 2: A helper that prepares the branch
# As printed in the book. See ERRATA.md for corrections.

import os, sys
from databricks.sdk import WorkspaceClient
from databricks.sdk.service.postgres import Branch, BranchSpec, Duration

PROJECT = "projects/shopstream"
w = WorkspaceClient()   # reads DATABRICKS_HOST, CLIENT_ID and CLIENT_SECRET

pr = sys.argv[1]
branch_id = f"ci-pr-{pr}"
branch_name = f"{PROJECT}/branches/{branch_id}"

# Start from fresh production data on every run
try:
    w.postgres.delete_branch(name=branch_name).wait()
except Exception:
    pass   # no branch yet

w.postgres.create_branch(
    parent=PROJECT,
    branch_id=branch_id,
    branch=Branch(spec=BranchSpec(
        source_branch=f"{PROJECT}/branches/production",
        ttl=Duration(seconds=24 * 3600),
    )),
).wait()

endpoint = next(iter(w.postgres.list_endpoints(parent=branch_name)))

with open(os.environ["GITHUB_ENV"], "a") as env:
    env.write(f"ENDPOINT_NAME={endpoint.name}\n")
    env.write(f"PGHOST={endpoint.status.hosts.host}\n")
