# Mastering Databricks Lakebase, January 2027 edition
# Chapter 6 hands-on, Step 3: Run a light load, then a heavy one
# As printed in the book. See ERRATA.md for corrections.

# Light: 4 clients for 5 minutes
pgbench -c 4 -j 2 -T 300 -P 30

# Heavy: 64 clients for 10 minutes
pgbench -c 64 -j 8 -T 600 -P 30
