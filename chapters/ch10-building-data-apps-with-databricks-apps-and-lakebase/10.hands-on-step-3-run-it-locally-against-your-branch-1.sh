# Mastering Databricks Lakebase, January 2027 edition
# Chapter 10 hands-on, Step 3: Run it locally against your branch
# As printed in the book. See ERRATA.md for corrections.

databricks auth login
export LAKEBASE_ENDPOINT="projects/shopstream/branches/dev-<name>/endpoints/<endpoint-id>"
export PGHOST="<dev branch host>" PGDATABASE=databricks_postgres PGUSER="you@example.com"
pip install -r requirements.txt
flask --app app run --port 8000
