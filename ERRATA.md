# Errata and notes

For *Mastering Databricks Lakebase*, January 2027 edition. Listings in [`chapters/`](chapters) match the book as printed; the assembled, corrected code is in [`shopstream/`](shopstream).

All nine corrections below were made in the book itself on 26 December 2026, and `chapters/` was updated to match. Copies bought before then still have the printed versions in the "Printed" column, so use this table if your copy differs from `chapters/`.

## Corrections to printed listings

| Where | Printed (copies before 26 Dec 2026) | Correct | Also in |
| --- | --- | --- | --- |
| Section 14.3, `EXPLAIN ANALYZE` | `o.total` and `o.created_at` | `o.total_amount` and `o.placed_at`. The `shop.orders` columns from Chapter 4 are `total_amount` and `placed_at` | `shopstream/ops/postgres_troubleshooting.sql` |
| Chapter 14 hands-on, Step 2 | `INSERT INTO shop.orders (customer_id, total, created_at)` | `(customer_id, total_amount, placed_at)` | (lab step, not in `shopstream/`) |
| Chapter 14 hands-on, Steps 2 and 6 | Drops and recreates `orders_customer_created_idx` | That index does not exist. The order-history index from Chapter 4 is `orders_customer_recent`, so the printed Step 2 leaves it in place and the query never becomes slow. Drop `shop.orders_customer_recent` in Step 2, and in Step 6 recreate it with `ON shop.orders (customer_id, placed_at DESC) INCLUDE (public_id, status, total_amount)` | (lab step) |
| Section 15.3, copying lost rows back | `WHERE created_at < …` and `INSERT INTO shop.orders SELECT * FROM orders_lost` | `WHERE placed_at < …`, and `INSERT INTO shop.orders OVERRIDING SYSTEM VALUE SELECT …`. Without `OVERRIDING SYSTEM VALUE` Postgres refuses to insert into `order_id`, which is `GENERATED ALWAYS AS IDENTITY` | `shopstream/ops/restore_lost_orders.sh` |
| Chapter 15 hands-on, Part A | `DELETE FROM shop.orders WHERE created_at < …` | `WHERE placed_at < …` | (lab step) |
| Section 16.7, checksum | `total::text` and `created_at` | `total_amount::text` and `placed_at` | `shopstream/migration/05_validate.sql` |
| Section 16.3, `db-pr.yml` | `env: { DATABRICKS_HOST: ${{ secrets.DATABRICKS_HOST }}, … }` | Quote each value: `env: { DATABRICKS_HOST: "${{ secrets.DATABRICKS_HOST }}", … }`. An unquoted `${{ }}` inside `{ }` is not valid YAML, so GitHub rejects the workflow | `shopstream/ci/github-workflows/db-pr.yml` |
| Chapter 12 hands-on, Step 2 | Create `support.articles` from Section 12.3 | Leave out `REFERENCES shop.products` on `product_id`: the separate `shopstream-search-lab` project has no `shop` schema, so the `CREATE TABLE` fails | `shopstream/search/setup.sql` |
| Chapter 4 hands-on, Step 3 | Ends with `ANALYZE shop.customers, shop.orders;` | `VACUUM (ANALYZE) shop.customers, shop.orders;`. Straight after a bulk load the visibility map is empty, so Step 4 shows a bitmap scan and a sort rather than the promised `Index Only Scan`. `VACUUM` sets the map | `shopstream/data/sample_data.sql` |

## Where `shopstream/` differs from the book, on purpose

- **No `DROP SCHEMA`.** `migrations/V001__create_shop_schema.sql` is the Chapter 4 schema without the first line, because a migration should never drop data. It also creates the A2 index `orders_customer_recent` that Chapter 4 adds in Step 4.
- **`gen_random_uuid()` instead of `uuidv7()`.** The book's project is created on Postgres 17, and `uuidv7()` needs Postgres 18. Chapter 4 already tells you to make this change on 16 or 17. On 18 or later you can switch back.
- **Migrations, numbered.** The schema changes from Chapters 9, 10, 11 and 13 are `V002` to `V005`, so `scripts/migrate.sh` (Chapter 5) builds the whole database in one run.
- **`db.py` works without a workspace.** When `LAKEBASE_ENDPOINT` is not set, the pool connects with `DATABASE_URL` or plain `PG*` variables instead of fetching an OAuth token. This lets the tests run against a local Postgres. With `LAKEBASE_ENDPOINT` set it behaves as printed.
- **The agent.** `agent/agent.py` reads the chat endpoint from `CHAT_ENDPOINT` and adds the Chapter 12 `search_help` tool when `ENABLE_SEARCH_HELP=1`. `agent/tools.py` adds the `Jsonb` import that the Section 11.5 fragment leaves out.
- **CI workflows** are in `shopstream/ci/github-workflows/`, not `.github/workflows/`, so they do not run in this repository. See [`shopstream/ci/README.md`](shopstream/ci/README.md).

## Not included

- `scripts/test.sh`, which the Section 16.3 workflow calls: it is your own test runner. `scripts/migrate.sh` can be adapted for its migrate step.
- Chapter 6's pgbench commands and Chapter 7's permission commands, which need your own hosts and group names: they are in `chapters/` as printed.
- Real help-centre articles: `data/help_articles.json` holds the four short examples from Chapter 12.

## What has been tested

- **Tested on PostgreSQL 16 (December 2026):** the migrations, the sample data (50,000 customers, 500,000 orders), the Chapter 4 constraints, redemptions and idempotency keys, the A2 index plan, replica identity, the masked support view, the corrected restore insert, the validation and sequence scripts, the loyalty app's routes, and the agent's `credit_points` retry behaviour. 18 tests in `shopstream/tests/`.
- **Checked for syntax only:** every Python file, shell script and workflow YAML file.
- **Not yet run in a Databricks workspace:** OAuth connections, the SDK and CLI calls, synced tables, Change Data Feed, the declarative pipeline, Databricks Apps deployment, the LangGraph agent, Lakebase Search, Terraform and the migration scripts.

Found a problem? Open an issue with the section number and the error message.
