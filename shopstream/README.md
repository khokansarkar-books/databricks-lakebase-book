# ShopStream

The running example from *Mastering Databricks Lakebase*, assembled from the book's listings so you can run it. Every file begins with a comment naming the section it comes from. Where this code differs from the printed listings, [`../ERRATA.md`](../ERRATA.md) says why.

| Folder | What it holds | Chapters |
| --- | --- | --- |
| `migrations/` | The `shop` and `agent` schemas as numbered migrations: tables, keys, constraints, indexes, the ledger's `acted_by` column, agent memory and action log, the masked support view and replica identity for Change Data Feed | 4, 9, 10, 11, 13 |
| `data/` | `sample_data.sql` (50,000 customers, 500,000 orders) and the help articles for search | 4, 12 |
| `scripts/` | `migrate.sh` (applies every migration with a fresh OAuth token), `ci_branch.py` (a branch per pull request) and `masking.sql` for the masked-base branch | 5 |
| `ci/github-workflows/` | The pull-request and cleanup workflows from Chapter 5, and the Chapter 16 single-file version | 5, 16 |
| `app/` | The loyalty app for Databricks Apps: `app.py`, `db.py` (a pool that refreshes OAuth tokens), `app.yaml` and the least-privilege `grants.sql` | 10 |
| `agent/` | The LangGraph support agent with Postgres checkpoints and long-term memory, the idempotent `credit_points` tool and the `search_help` tool | 11, 12 |
| `search/` | Lakebase Search setup, vector, BM25 and hybrid queries, an article loader and a script that compares the three searches | 12 |
| `lakehouse/` | Gold tables, the Unity Catalog registration, the synced table, the orders current-state view, daily sales and the Lakeflow pipeline that reads Change Data Feed | 7, 8, 9 |
| `ops/` | Troubleshooting queries, role timeouts, telemetry, audit and billing queries, security checks, backup and the point-in-time restore script | 13, 14, 15 |
| `terraform/` | ShopStream's production project, branch, HA endpoint, app role, database and catalog | 16 |
| `migration/` | Moving an existing Postgres in: built-in migration, `pg_dump`, logical replication, validation and sequence reset | 16 |
| `tests/` | 18 pytest tests that run against a plain Postgres 16 or later | |

## Order to run things

1. `scripts/migrate.sh` on a development branch, then `psql -f data/sample_data.sql`
2. In the lakehouse: `lakehouse/register_catalog.py`, `01_customer_ltv.sql`, `02_customer_scores.sql`, then `create_synced_table.py`
3. `app/` locally, then deploy it and apply `app/grants.sql`
4. `agent/run_agent.py`
5. In the separate search project: `search/setup.sql`, `load_articles.py`, `indexes.sql`, `search.py`
6. Turn on Lakebase Change Data Feed for the `shop` schema (Section 9.4), then `lakehouse/03_orders_current.sql`, `04_daily_sales.sql` and the pipeline in `lakehouse/pipeline/`
7. `ops/`, `terraform/` and `migration/` when you reach Chapters 13 to 16

## Environment variables

| Variable | Used by | Example |
| --- | --- | --- |
| `ENDPOINT_NAME` | `scripts/migrate.sh` | `projects/shopstream/branches/dev-you/endpoints/<id>` |
| `LAKEBASE_ENDPOINT` | `app/`, `agent/`, `search/` | the same endpoint name |
| `PGHOST`, `PGDATABASE`, `PGUSER` | everything that connects | from the branch's Connect dialog |
| `CHAT_ENDPOINT` | `agent/agent.py` | your chat model serving endpoint |
| `EMBEDDING_ENDPOINT` | `search/`, `agent/` | your embedding serving endpoint |
| `TEST_DATABASE_URL` | `tests/` | `postgresql://postgres@localhost:5432/shopstream_test` |
