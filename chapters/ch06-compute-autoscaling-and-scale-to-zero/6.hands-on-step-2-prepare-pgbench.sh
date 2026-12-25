# Mastering Databricks Lakebase, January 2027 edition
# Chapter 6 hands-on, Step 2: Prepare pgbench
# As printed in the book. See ERRATA.md for corrections.

export PGHOST=<load-test endpoint host>
export PGDATABASE=databricks_postgres
export PGUSER=you@example.com
export PGSSLMODE=require
export PGPASSWORD=<oauth token>

pgbench -i -s 50
