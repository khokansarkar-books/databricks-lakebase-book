# Mastering Databricks Lakebase, January 2027 edition
# Section 10.7 Deploying, previewing and running in production, "Deploy"
# As printed in the book. See ERRATA.md for corrections.

databricks sync . /Workspace/Users/<you>/shopstream-app
databricks apps deploy shopstream-app \
  --source-code-path /Workspace/Users/<you>/shopstream-app
