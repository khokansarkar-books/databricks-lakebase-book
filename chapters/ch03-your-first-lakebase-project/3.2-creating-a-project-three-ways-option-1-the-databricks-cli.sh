# Mastering Databricks Lakebase, January 2027 edition
# Section 3.2 Creating a project three ways, "Option 1: the Databricks CLI"
# As printed in the book. See ERRATA.md for corrections.

databricks auth login --host https://<your-workspace>.cloud.databricks.com

databricks postgres create-project shopstream \
  --json '{"spec": {"display_name": "ShopStream", "pg_version": 17}}'

databricks postgres get-project projects/shopstream
