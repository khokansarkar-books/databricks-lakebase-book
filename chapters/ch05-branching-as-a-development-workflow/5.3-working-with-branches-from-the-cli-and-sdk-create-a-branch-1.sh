# Mastering Databricks Lakebase, January 2027 edition
# Section 5.3 Working with branches from the CLI and SDK, "Create a branch"
# As printed in the book. See ERRATA.md for corrections.

databricks postgres create-branch projects/shopstream dev-alice \
  --json '{
    "spec": {
      "source_branch": "projects/shopstream/branches/production",
      "ttl": "604800s"
    }
  }'
