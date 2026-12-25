# Mastering Databricks Lakebase, January 2027 edition
# Section 5.3 Working with branches from the CLI and SDK, "Find the branch's compute and connect"
# As printed in the book. See ERRATA.md for corrections.

databricks postgres list-endpoints projects/shopstream/branches/dev-alice

databricks postgres generate-database-credential \
  projects/shopstream/branches/dev-alice/endpoints/<endpoint-id>
