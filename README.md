<div align="center">

<a href="https://www.amazon.com/dp/B0HV24RDYT"><img src="docs/images/cover.jpg" width="240" alt="Mastering Databricks Lakebase book cover"></a>

# Mastering Databricks Lakebase

**Serverless Postgres for Apps, AI Agents and the Lakehouse**

Companion code for the book by **Khokan Sarkar**<br>
January 2027 edition · The Databricks Data and AI Engineering Series

[**Kindle**](https://www.amazon.com/dp/B0HV24RDYT) · [**Paperback**](https://www.amazon.com/dp/B0HW7L3YQF)

</div>

## About the book

Most companies run one database for their applications and another for analytics, and spend time and money copying data between them. Databricks Lakebase puts a fully managed, serverless PostgreSQL database inside the Databricks platform, so apps, AI agents and analytics can share one governed copy of the data.

*Mastering Databricks Lakebase* explains how Lakebase works underneath, then builds a real system on it across 17 chapters: **ShopStream**, an online retailer whose orders, loyalty points, support agent and product search all run on Lakebase, connected to its lakehouse in both directions.

## What you will build

- A transactional Postgres schema with safe loyalty redemptions and idempotent checkouts
- Database branches for every developer and pull request, with masked data and CI workflows
- Live Lakebase data in Unity Catalog, joined with lakehouse tables
- Synced tables that serve lakehouse scores to the app, and a Change Data Feed pipeline back to Delta
- A loyalty app on Databricks Apps with least-privilege OAuth access
- A LangGraph support agent whose memory and action log live in Postgres
- Hybrid vector and BM25 keyword search inside Postgres
- Monitoring, backups, Terraform and migration scripts for production

<p align="center">
<img src="docs/images/figure-1-3-where-lakebase-fits.png" width="760" alt="Figure 1.3: Where Lakebase fits in the Databricks platform"><br>
<em>Figure 1.3 · Where Lakebase fits in the Databricks platform</em>
</p>

<p align="center">
<img src="docs/images/figure-2-3-copy-on-write-branching.png" width="760" alt="Figure 2.3: Copy-on-write branching"><br>
<em>Figure 2.3 · Copy-on-write branching: shared history up to the branch point, separate pages after it</em>
</p>

<p align="center">
<img src="docs/images/figure-17-1-finished-platform.png" width="760" alt="Figure 17.1: The finished ShopStream platform"><br>
<em>Figure 17.1 · The finished ShopStream platform, with every piece from Chapters 1–16</em>
</p>

<p align="center">
Get the book: <a href="https://www.amazon.com/dp/B0HV24RDYT"><b>Kindle</b></a> · <a href="https://www.amazon.com/dp/B0HW7L3YQF"><b>Paperback</b></a>
</p>

## What is in this repository

| Folder | What it holds |
| --- | --- |
| [`chapters/`](chapters) | All 124 listings from the book, exactly as printed, one file each, named by section number, with an [index](chapters/README.md) |
| [`shopstream/`](shopstream) | The ShopStream project assembled so you can run it: migrations, sample data, the loyalty app, the support agent, hybrid search, lakehouse SQL, operations scripts, Terraform, migration scripts and tests |
| [`ERRATA.md`](ERRATA.md) | Corrections to printed listings, and where `shopstream/` differs from them |

## Requirements

- A Databricks workspace with Lakebase, and the Databricks CLI signed in (`databricks auth login`)
- Python 3.10 or later and `psql` (the Postgres client tools)
- For the agent: a chat model serving endpoint. For search: an embedding endpoint and a separate project with Lakebase Search turned on (Chapter 12)
- For the tests only: any Postgres 16 or later on your laptop

## Run it

The steps follow the book. Use a development branch, never production, for anything that loads sample data.

**1. Create the project and a branch** (Chapters 3 and 5)

```bash
databricks postgres create-project shopstream \
  --json '{"spec": {"display_name": "ShopStream", "pg_version": 17}}'
databricks postgres create-branch projects/shopstream dev-you \
  --json '{"spec": {"source_branch": "projects/shopstream/branches/production", "ttl": "604800s"}}'
databricks postgres list-endpoints projects/shopstream/branches/dev-you
```

**2. Apply the migrations and load sample data** (Chapters 4, 5, 9, 10, 11 and 13)

```bash
cd shopstream
export ENDPOINT_NAME="projects/shopstream/branches/dev-you/endpoints/<endpoint-id>"
export PGHOST="<branch host>" PGDATABASE=databricks_postgres PGUSER="you@example.com"
./scripts/migrate.sh
psql -f data/sample_data.sql        # 50,000 customers and 500,000 orders
```

**3. Run the loyalty app** (Chapter 10)

```bash
cd app
export LAKEBASE_ENDPOINT="$ENDPOINT_NAME"
pip install -r requirements.txt
flask --app app run --port 8000
curl localhost:8000/api/customers/customer42@example.com
```

The customer route reads `serving.customer_scores_synced`, which Chapter 8 creates from the lakehouse (`lakehouse/02_customer_scores.sql`, then `lakehouse/create_synced_table.py`). Deploy with `app.yaml` and the steps in Section 10.7, then apply `app/grants.sql`.

**4. Run the support agent** (Chapter 11)

```bash
cd agent
pip install -r requirements.txt
export CHAT_ENDPOINT="<your chat model serving endpoint>"
python run_agent.py            # first conversation
python run_agent.py --second   # a new process: the agent remembers
psql -f inspect_memory.sql
```

**5. Try hybrid search** (Chapter 12), in the separate `shopstream-search-lab` project: run `search/setup.sql`, `python search/load_articles.py`, `search/indexes.sql`, then `python search/search.py "my light keeps blinking"`.

The folders `lakehouse/`, `ops/`, `terraform/`, `migration/` and `ci/` each start with a comment naming the section they come from. [`shopstream/README.md`](shopstream/README.md) describes every file.

## Expected results

- `migrate.sh` creates 8 tables and 1 view in the `shop` and `agent` schemas
- `sample_data.sql` loads 50,000 customers, 50,000 loyalty accounts and 500,000 orders
- The order-history query from Chapter 4 (access pattern A2) uses `Index Only Scan using orders_customer_recent`
- Redeeming the same `request_id` twice returns `"already processed"` the second time

## Tests

The tests run the schema, sample data, the app's routes and the agent's idempotent tool against a plain Postgres, with no Databricks workspace:

```bash
cd shopstream
pip install -r tests/requirements.txt
export TEST_DATABASE_URL=postgresql://postgres@localhost:5432/shopstream_test
pytest tests/
```

All 18 tests pass on PostgreSQL 16. **The code has not yet been run in a Databricks workspace.** Lakebase-only features (OAuth tokens, synced tables, Change Data Feed, Lakebase Search, Terraform resources) are untested; please open an issue if something fails.

## Clean up

```bash
databricks postgres delete-branch projects/shopstream/branches/dev-you
databricks apps delete shopstream-app
```

Delete `shopstream-search-lab` and any synced tables you created when you have finished with them. Branches you create with a TTL expire on their own.

## Enjoying the book?

If this book or its code helped you, please consider leaving a short, honest review on Amazon. Reviews help other engineers find the book and help keep the series up to date.

**[Write a review on Amazon](https://www.amazon.com/review/create-review?asin=B0HV24RDYT)** · ⭐ Star this repository on GitHub

## On the website

- [Posts from this book](https://khokansarkar-books.github.io/books/databricks-lakebase/#posts): short, practical fixes for real problems

## Also in The Databricks Data and AI Engineering Series

- [Databricks for Data Engineers](https://www.amazon.com/dp/B0HRVF55LK)
- [Mastering Databricks Lakeflow](https://www.amazon.com/dp/B0GZ46MK6C)
- [Mastering Databricks Unity Catalog](https://www.amazon.com/dp/B0HQQ1GY8Z)
- [The Data Architect's Guide to Databricks](https://www.amazon.com/dp/B0HCPJPNCR)
- [Databricks AI/BI and Advanced Analytics](https://www.amazon.com/dp/B0HR22G39N)
- [Databricks Genie & Ontology](https://www.amazon.com/dp/B0HSLNZZGW)
- [Building AI Agents on Databricks](https://www.amazon.com/dp/B0HRSRTC3T)
- [Building Production Agentic Solutions on Databricks](https://www.amazon.com/dp/B0HPWNDSDM)

[All books by Khokan Sarkar on Amazon](https://www.amazon.com/s?k=Khokan+Sarkar+Databricks)

## Licence and trademarks

The code in this repository is under the [MIT licence](LICENSE). The book's text, diagrams, cover and the images in `docs/images` are © 2026 Khokan Sarkar, all rights reserved.

Databricks, Lakebase, Delta Lake, Unity Catalog and related names are trademarks of Databricks, Inc. PostgreSQL is a trademark of the PostgreSQL Community Association. This is an independent project, not endorsed by Databricks, Inc.
