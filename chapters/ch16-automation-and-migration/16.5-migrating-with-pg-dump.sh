# Mastering Databricks Lakebase, January 2027 edition
# Section 16.5 Migrating with pg_dump
# As printed in the book. See ERRATA.md for corrections.

# 1. Stop writes to the source (maintenance mode)

# 2. Dump in parallel, directory format
pg_dump "$SOURCE_URL" --format=directory --jobs=8 --no-owner --no-privileges \
        --file=orders_dump

# 3. Restore into Lakebase
pg_restore --dbname="$LAKEBASE_URL" --jobs=8 --no-owner --no-privileges orders_dump

# 4. Refresh statistics
psql "$LAKEBASE_URL" -c "ANALYZE;"
