# Mastering Databricks Lakebase, January 2027 edition
# Section 15.5 Exports and disaster recovery
# As printed in the book. See ERRATA.md for corrections.

# Logical backup of the shop schema in Postgres custom format
pg_dump "$PROD_URL" --schema=shop --format=custom --file=shop_2026-11-30.dump

# Store it in a Unity Catalog volume
databricks fs cp shop_2026-11-30.dump dbfs:/Volumes/ops/backups/lakebase/

# Test the restore into a scratch branch
pg_restore --dbname="$SCRATCH_URL" --no-owner --clean --if-exists shop_2026-11-30.dump
