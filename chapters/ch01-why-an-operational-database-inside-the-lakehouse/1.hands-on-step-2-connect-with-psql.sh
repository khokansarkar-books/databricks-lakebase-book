# Mastering Databricks Lakebase, January 2027 edition
# Chapter 1 hands-on, Step 2: Connect with psql
# As printed in the book. See ERRATA.md for corrections.

export PGPASSWORD='<oauth-token>'
psql 'postgresql://you%40example.com@ep-example-123.databricks.com/databricks_postgres?sslmode=require'
