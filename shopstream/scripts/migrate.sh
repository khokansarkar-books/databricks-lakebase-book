#!/usr/bin/env bash
# Apply every migration in order with psql (Chapter 5, hands-on Step 3).
#   With ENDPOINT_NAME set, fetches a one-hour OAuth token with the Databricks CLI.
#   Without it, uses your own PG* variables or DATABASE_URL (for example a local Postgres).
set -euo pipefail
cd "$(dirname "$0")/.."
if [[ -n "${ENDPOINT_NAME:-}" ]]; then
  export PGPASSWORD=$(databricks postgres generate-database-credential \
    "$ENDPOINT_NAME" --output json | jq -r .token)
  export PGSSLMODE=${PGSSLMODE:-require}
fi
for f in migrations/V*.sql; do
  echo "Applying $f"
  psql ${DATABASE_URL:+"$DATABASE_URL"} -v ON_ERROR_STOP=1 -q -f "$f"
done
