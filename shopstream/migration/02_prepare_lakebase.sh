#!/usr/bin/env bash
# Section 16.6: create the empty tables in Lakebase (replication copies data, not schema)
pg_dump "$SOURCE_URL" --schema-only --schema=shop --no-owner --no-privileges \
  | psql "$LAKEBASE_URL"
