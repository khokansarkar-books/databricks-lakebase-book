# Listings by chapter

All 124 code listings from *Mastering Databricks Lakebase* (January 2027 edition), exactly as printed, one file each. File names start with the section number; hands-on listings are named by step.

Many listings are fragments or contain placeholders such as `<endpoint-id>` or `<app-client-id>`: replace those with your own values. For assembled, runnable code, use [`../shopstream/`](../shopstream). Corrections to printed listings are in [`../ERRATA.md`](../ERRATA.md).

Chapter 17 (the capstone) has no new listings: it brings the earlier ones together, as `shopstream/` does.

## Chapter 1: Why an Operational Database Inside the Lakehouse?

| File | Where in the book |
| --- | --- |
| [`1.hands-on-step-2-connect-with-psql.sh`](ch01-why-an-operational-database-inside-the-lakehouse/1.hands-on-step-2-connect-with-psql.sh) | Chapter 1 hands-on, Step 2: Connect with psql |
| [`1.hands-on-step-3-create-shopstream-s-first-table.sql`](ch01-why-an-operational-database-inside-the-lakehouse/1.hands-on-step-3-create-shopstream-s-first-table.sql) | Chapter 1 hands-on, Step 3: Create ShopStream's first table |

## Chapter 2: How Lakebase Works

| File | Where in the book |
| --- | --- |
| [`2.3-following-a-write-and-a-read-the-write-path.sql`](ch02-how-lakebase-works/2.3-following-a-write-and-a-read-the-write-path.sql) | Section 2.3 Following a write and a read, "The write path" |
| [`2.hands-on-step-2-watch-the-lsn-advance.sql`](ch02-how-lakebase-works/2.hands-on-step-2-watch-the-lsn-advance.sql) | Chapter 2 hands-on, Step 2: Watch the LSN advance |
| [`2.hands-on-step-4-prove-the-branches-are-isolated.sql`](ch02-how-lakebase-works/2.hands-on-step-4-prove-the-branches-are-isolated.sql) | Chapter 2 hands-on, Step 4: Prove the branches are isolated |

## Chapter 3: Your First Lakebase Project

| File | Where in the book |
| --- | --- |
| [`3.1-the-resource-model.txt`](ch03-your-first-lakebase-project/3.1-the-resource-model.txt) | Section 3.1 The resource model |
| [`3.2-creating-a-project-three-ways-option-1-the-databricks-cli.sh`](ch03-your-first-lakebase-project/3.2-creating-a-project-three-ways-option-1-the-databricks-cli.sh) | Section 3.2 Creating a project three ways, "Option 1: the Databricks CLI" |
| [`3.2-creating-a-project-three-ways-option-2-the-python-sdk.py`](ch03-your-first-lakebase-project/3.2-creating-a-project-three-ways-option-2-the-python-sdk.py) | Section 3.2 Creating a project three ways, "Option 2: the Python SDK" |
| [`3.4-roles-and-authentication-creating-oauth-roles-with-sql-1.sql`](ch03-your-first-lakebase-project/3.4-roles-and-authentication-creating-oauth-roles-with-sql-1.sql) | Section 3.4 Roles and authentication, "Creating OAuth roles with SQL" |
| [`3.4-roles-and-authentication-creating-oauth-roles-with-sql-2.sql`](ch03-your-first-lakebase-project/3.4-roles-and-authentication-creating-oauth-roles-with-sql-2.sql) | Section 3.4 Roles and authentication, "Creating OAuth roles with SQL" |
| [`3.4-roles-and-authentication-creating-oauth-roles-with-sql-3.sh`](ch03-your-first-lakebase-project/3.4-roles-and-authentication-creating-oauth-roles-with-sql-3.sh) | Section 3.4 Roles and authentication, "Creating OAuth roles with SQL" |
| [`3.hands-on-step-1-install-the-libraries.sh`](ch03-your-first-lakebase-project/3.hands-on-step-1-install-the-libraries.sh) | Chapter 3 hands-on, Step 1: Install the libraries |
| [`3.hands-on-step-2-collect-the-connection-details.sh`](ch03-your-first-lakebase-project/3.hands-on-step-2-collect-the-connection-details.sh) | Chapter 3 hands-on, Step 2: Collect the connection details |
| [`3.hands-on-step-3-a-pool-that-refreshes-its-own-token.py`](ch03-your-first-lakebase-project/3.hands-on-step-3-a-pool-that-refreshes-its-own-token.py) | Chapter 3 hands-on, Step 3: A pool that refreshes its own tokens |
| [`3.hands-on-step-4-create-the-remaining-tables.py`](ch03-your-first-lakebase-project/3.hands-on-step-4-create-the-remaining-tables.py) | Chapter 3 hands-on, Step 4: Create the remaining tables |
| [`3.hands-on-step-5-add-a-teammate.sql`](ch03-your-first-lakebase-project/3.hands-on-step-5-add-a-teammate.sql) | Chapter 3 hands-on, Step 5: Add a teammate |

## Chapter 4: Schema Design for Operational Workloads

| File | Where in the book |
| --- | --- |
| [`4.3-keys-identity-columns-uuids-and-natural-keys.sql`](ch04-schema-design-for-operational-workloads/4.3-keys-identity-columns-uuids-and-natural-keys.sql) | Section 4.3 Keys: identity columns, UUIDs and natural keys |
| [`4.6-jsonb-for-flexible-attributes.sql`](ch04-schema-design-for-operational-workloads/4.6-jsonb-for-flexible-attributes.sql) | Section 4.6 JSONB for flexible attributes |
| [`4.7-transactions-and-concurrency-redeeming-points-safely-a4.sql`](ch04-schema-design-for-operational-workloads/4.7-transactions-and-concurrency-redeeming-points-safely-a4.sql) | Section 4.7 Transactions and concurrency, "Redeeming points safely (A4)" |
| [`4.7-transactions-and-concurrency-idempotency-keys.sql`](ch04-schema-design-for-operational-workloads/4.7-transactions-and-concurrency-idempotency-keys.sql) | Section 4.7 Transactions and concurrency, "Idempotency keys" |
| [`4.8-postgres-extensions-on-lakebase.sql`](ch04-schema-design-for-operational-workloads/4.8-postgres-extensions-on-lakebase.sql) | Section 4.8 Postgres extensions on Lakebase |
| [`4.hands-on-step-2-rebuild-the-schema.sql`](ch04-schema-design-for-operational-workloads/4.hands-on-step-2-rebuild-the-schema.sql) | Chapter 4 hands-on, Step 2: Rebuild the schema |
| [`4.hands-on-step-3-load-sample-data.sql`](ch04-schema-design-for-operational-workloads/4.hands-on-step-3-load-sample-data.sql) | Chapter 4 hands-on, Step 3: Load sample data |
| [`4.hands-on-step-4-read-the-plan-before-and-after-1.sql`](ch04-schema-design-for-operational-workloads/4.hands-on-step-4-read-the-plan-before-and-after-1.sql) | Chapter 4 hands-on, Step 4: Read the plan before and after |
| [`4.hands-on-step-4-read-the-plan-before-and-after-2.sql`](ch04-schema-design-for-operational-workloads/4.hands-on-step-4-read-the-plan-before-and-after-2.sql) | Chapter 4 hands-on, Step 4: Read the plan before and after |
| [`4.hands-on-step-5-try-to-break-the-rules.sql`](ch04-schema-design-for-operational-workloads/4.hands-on-step-5-try-to-break-the-rules.sql) | Chapter 4 hands-on, Step 5: Try to break the rules |

## Chapter 5: Branching as a Development Workflow

| File | Where in the book |
| --- | --- |
| [`5.3-working-with-branches-from-the-cli-and-sdk-create-a-branch-1.sh`](ch05-branching-as-a-development-workflow/5.3-working-with-branches-from-the-cli-and-sdk-create-a-branch-1.sh) | Section 5.3 Working with branches from the CLI and SDK, "Create a branch" |
| [`5.3-working-with-branches-from-the-cli-and-sdk-create-a-branch-2.py`](ch05-branching-as-a-development-workflow/5.3-working-with-branches-from-the-cli-and-sdk-create-a-branch-2.py) | Section 5.3 Working with branches from the CLI and SDK, "Create a branch" |
| [`5.3-working-with-branches-from-the-cli-and-sdk-find-the-branch-s-compute-and.sh`](ch05-branching-as-a-development-workflow/5.3-working-with-branches-from-the-cli-and-sdk-find-the-branch-s-compute-and.sh) | Section 5.3 Working with branches from the CLI and SDK, "Find the branch's compute and connect" |
| [`5.4-schema-migrations-on-branches-pick-a-migration-tool.txt`](ch05-branching-as-a-development-workflow/5.4-schema-migrations-on-branches-pick-a-migration-tool.txt) | Section 5.4 Schema migrations on branches, "Pick a migration tool" |
| [`5.6-sensitive-data-in-branches.sql`](ch05-branching-as-a-development-workflow/5.6-sensitive-data-in-branches.sql) | Section 5.6 Sensitive data in branches |
| [`5.hands-on-step-1-prepare-a-service-principal.sql`](ch05-branching-as-a-development-workflow/5.hands-on-step-1-prepare-a-service-principal.sql) | Chapter 5 hands-on, Step 1: Prepare a service principal |
| [`5.hands-on-step-2-a-helper-that-prepares-the-branch.py`](ch05-branching-as-a-development-workflow/5.hands-on-step-2-a-helper-that-prepares-the-branch.py) | Chapter 5 hands-on, Step 2: A helper that prepares the branch |
| [`5.hands-on-step-3-the-pull-request-workflow.yml`](ch05-branching-as-a-development-workflow/5.hands-on-step-3-the-pull-request-workflow.yml) | Chapter 5 hands-on, Step 3: The pull-request workflow |
| [`5.hands-on-step-4-the-cleanup-workflow.yml`](ch05-branching-as-a-development-workflow/5.hands-on-step-4-the-cleanup-workflow.yml) | Chapter 5 hands-on, Step 4: The cleanup workflow |
| [`5.hands-on-step-5-try-it.sql`](ch05-branching-as-a-development-workflow/5.hands-on-step-5-try-it.sql) | Chapter 5 hands-on, Step 5: Try it |

## Chapter 6: Compute, Autoscaling and Scale-to-Zero

| File | Where in the book |
| --- | --- |
| [`6.4-connections-and-pooling.ini`](ch06-compute-autoscaling-and-scale-to-zero/6.4-connections-and-pooling.ini) | Section 6.4 Connections and pooling |
| [`6.5-read-replicas.sh`](ch06-compute-autoscaling-and-scale-to-zero/6.5-read-replicas.sh) | Section 6.5 Read replicas |
| [`6.hands-on-step-2-prepare-pgbench.sh`](ch06-compute-autoscaling-and-scale-to-zero/6.hands-on-step-2-prepare-pgbench.sh) | Chapter 6 hands-on, Step 2: Prepare pgbench |
| [`6.hands-on-step-3-run-a-light-load-then-a-heavy-one.sh`](ch06-compute-autoscaling-and-scale-to-zero/6.hands-on-step-3-run-a-light-load-then-a-heavy-one.sh) | Chapter 6 hands-on, Step 3: Run a light load, then a heavy one |
| [`6.hands-on-step-5-watch-it-sleep-and-wake.sh`](ch06-compute-autoscaling-and-scale-to-zero/6.hands-on-step-5-watch-it-sleep-and-wake.sh) | Chapter 6 hands-on, Step 5: Watch it sleep and wake |

## Chapter 7: Governing Lakebase with Unity Catalog

| File | Where in the book |
| --- | --- |
| [`7.2-project-permissions.sh`](ch07-governing-lakebase-with-unity-catalog/7.2-project-permissions.sh) | Section 7.2 Project permissions |
| [`7.3-registering-a-lakebase-database-in-unity-catalog-register-with-the-sdk.py`](ch07-governing-lakebase-with-unity-catalog/7.3-registering-a-lakebase-database-in-unity-catalog-register-with-the-sdk.py) | Section 7.3 Registering a Lakebase database in Unity Catalog, "Register with the SDK" |
| [`7.4-querying-lakebase-from-databricks-sql-1.sql`](ch07-governing-lakebase-with-unity-catalog/7.4-querying-lakebase-from-databricks-sql-1.sql) | Section 7.4 Querying Lakebase from Databricks SQL |
| [`7.4-querying-lakebase-from-databricks-sql-2.sql`](ch07-governing-lakebase-with-unity-catalog/7.4-querying-lakebase-from-databricks-sql-2.sql) | Section 7.4 Querying Lakebase from Databricks SQL |
| [`7.5-how-unity-catalog-grants-and-postgres-privileges-fit-togethe.sql`](ch07-governing-lakebase-with-unity-catalog/7.5-how-unity-catalog-grants-and-postgres-privileges-fit-togethe.sql) | Section 7.5 How Unity Catalog grants and Postgres privileges fit together |
| [`7.hands-on-step-2-build-a-small-gold-table.sql`](ch07-governing-lakebase-with-unity-catalog/7.hands-on-step-2-build-a-small-gold-table.sql) | Chapter 7 hands-on, Step 2: Build a small gold table |
| [`7.hands-on-step-3-join-live-and-gold.sql`](ch07-governing-lakebase-with-unity-catalog/7.hands-on-step-3-join-live-and-gold.sql) | Chapter 7 hands-on, Step 3: Join live and gold |
| [`7.hands-on-step-4-grant-read-access-to-one-table.sql`](ch07-governing-lakebase-with-unity-catalog/7.hands-on-step-4-grant-read-access-to-one-table.sql) | Chapter 7 hands-on, Step 4: Grant read access to one table |

## Chapter 8: Serving Lakehouse Data with Synced Tables

| File | Where in the book |
| --- | --- |
| [`8.3-creating-a-synced-table-with-the-python-sdk.py`](ch08-serving-lakehouse-data-with-synced-tables/8.3-creating-a-synced-table-with-the-python-sdk.py) | Section 8.3 Creating a synced table, "With the Python SDK" |
| [`8.3-creating-a-synced-table-with-the-cli.sh`](ch08-serving-lakehouse-data-with-synced-tables/8.3-creating-a-synced-table-with-the-cli.sh) | Section 8.3 Creating a synced table, "With the CLI" |
| [`8.3-creating-a-synced-table-running-a-triggered-sync.py`](ch08-serving-lakehouse-data-with-synced-tables/8.3-creating-a-synced-table-running-a-triggered-sync.py) | Section 8.3 Creating a synced table, "Running a Triggered sync" |
| [`8.6-using-synced-data-in-the-app.sql`](ch08-serving-lakehouse-data-with-synced-tables/8.6-using-synced-data-in-the-app.sql) | Section 8.6 Using synced data in the app |
| [`8.hands-on-step-1-build-the-source-table.sql`](ch08-serving-lakehouse-data-with-synced-tables/8.hands-on-step-1-build-the-source-table.sql) | Chapter 8 hands-on, Step 1: Build the source table |
| [`8.hands-on-step-3-read-it-from-the-app-s-database-1.sql`](ch08-serving-lakehouse-data-with-synced-tables/8.hands-on-step-3-read-it-from-the-app-s-database-1.sql) | Chapter 8 hands-on, Step 3: Read it from the app's database |
| [`8.hands-on-step-3-read-it-from-the-app-s-database-2.sql`](ch08-serving-lakehouse-data-with-synced-tables/8.hands-on-step-3-read-it-from-the-app-s-database-2.sql) | Chapter 8 hands-on, Step 3: Read it from the app's database |
| [`8.hands-on-step-4-change-a-score-and-sync-it.sql`](ch08-serving-lakehouse-data-with-synced-tables/8.hands-on-step-4-change-a-score-and-sync-it.sql) | Chapter 8 hands-on, Step 4: Change a score and sync it |

## Chapter 9: Moving Data Back to the Lakehouse

| File | Where in the book |
| --- | --- |
| [`9.4-setting-it-up-step-1-set-replica-identity-1.sql`](ch09-moving-data-back-to-the-lakehouse/9.4-setting-it-up-step-1-set-replica-identity-1.sql) | Section 9.4 Setting it up, "Step 1: Set replica identity" |
| [`9.4-setting-it-up-step-1-set-replica-identity-2.sql`](ch09-moving-data-back-to-the-lakehouse/9.4-setting-it-up-step-1-set-replica-identity-2.sql) | Section 9.4 Setting it up, "Step 1: Set replica identity" |
| [`9.4-setting-it-up-step-1-set-replica-identity-3.sql`](ch09-moving-data-back-to-the-lakehouse/9.4-setting-it-up-step-1-set-replica-identity-3.sql) | Section 9.4 Setting it up, "Step 1: Set replica identity" |
| [`9.5-what-lands-in-delta-from-history-to-current-state.sql`](ch09-moving-data-back-to-the-lakehouse/9.5-what-lands-in-delta-from-history-to-current-state.sql) | Section 9.5 What lands in Delta, "From history to current state" |
| [`9.6-lakebase-as-the-source-of-a-medallion-pipeline.sql`](ch09-moving-data-back-to-the-lakehouse/9.6-lakebase-as-the-source-of-a-medallion-pipeline.sql) | Section 9.6 Lakebase as the source of a medallion pipeline |
| [`9.hands-on-step-4-follow-an-order-1.sql`](ch09-moving-data-back-to-the-lakehouse/9.hands-on-step-4-follow-an-order-1.sql) | Chapter 9 hands-on, Step 4: Follow an order |
| [`9.hands-on-step-4-follow-an-order-2.sql`](ch09-moving-data-back-to-the-lakehouse/9.hands-on-step-4-follow-an-order-2.sql) | Chapter 9 hands-on, Step 4: Follow an order |
| [`9.hands-on-step-5-build-daily-sales.sql`](ch09-moving-data-back-to-the-lakehouse/9.hands-on-step-5-build-daily-sales.sql) | Chapter 9 hands-on, Step 5: Build daily sales |
| [`9.hands-on-step-6-watch-a-schema-change.sql`](ch09-moving-data-back-to-the-lakehouse/9.hands-on-step-6-watch-a-schema-change.sql) | Chapter 9 hands-on, Step 6: Watch a schema change |

## Chapter 10: Building Data Apps with Databricks Apps and Lakebase

| File | Where in the book |
| --- | --- |
| [`10.3-connecting-an-app-to-lakebase-option-a-a-database-resource-r.yml`](ch10-building-data-apps-with-databricks-apps-and-lakebase/10.3-connecting-an-app-to-lakebase-option-a-a-database-resource-r.yml) | Section 10.3 Connecting an app to Lakebase, "Option A: a database resource (recommended)" |
| [`10.3-connecting-an-app-to-lakebase-option-b-set-the-details-by-ha.yml`](ch10-building-data-apps-with-databricks-apps-and-lakebase/10.3-connecting-an-app-to-lakebase-option-b-set-the-details-by-ha.yml) | Section 10.3 Connecting an app to Lakebase, "Option B: set the details by hand" |
| [`10.5-building-the-app-db-py-the-connection-pool.py`](ch10-building-data-apps-with-databricks-apps-and-lakebase/10.5-building-the-app-db-py-the-connection-pool.py) | Section 10.5 Building the app, "db.py: the connection pool" |
| [`10.5-building-the-app-app-py-the-routes-1.py`](ch10-building-data-apps-with-databricks-apps-and-lakebase/10.5-building-the-app-app-py-the-routes-1.py) | Section 10.5 Building the app, "app.py: the routes" |
| [`10.5-building-the-app-app-py-the-routes-2.sql`](ch10-building-data-apps-with-databricks-apps-and-lakebase/10.5-building-the-app-app-py-the-routes-2.sql) | Section 10.5 Building the app, "app.py: the routes" |
| [`10.6-least-privilege-database-access.sql`](ch10-building-data-apps-with-databricks-apps-and-lakebase/10.6-least-privilege-database-access.sql) | Section 10.6 Least-privilege database access |
| [`10.7-deploying-previewing-and-running-in-production-deploy.sh`](ch10-building-data-apps-with-databricks-apps-and-lakebase/10.7-deploying-previewing-and-running-in-production-deploy.sh) | Section 10.7 Deploying, previewing and running in production, "Deploy" |
| [`10.hands-on-step-1-lay-out-the-project-1.txt`](ch10-building-data-apps-with-databricks-apps-and-lakebase/10.hands-on-step-1-lay-out-the-project-1.txt) | Chapter 10 hands-on, Step 1: Lay out the project |
| [`10.hands-on-step-1-lay-out-the-project-2.txt`](ch10-building-data-apps-with-databricks-apps-and-lakebase/10.hands-on-step-1-lay-out-the-project-2.txt) | Chapter 10 hands-on, Step 1: Lay out the project |
| [`10.hands-on-step-3-run-it-locally-against-your-branch-1.sh`](ch10-building-data-apps-with-databricks-apps-and-lakebase/10.hands-on-step-3-run-it-locally-against-your-branch-1.sh) | Chapter 10 hands-on, Step 3: Run it locally against your branch |
| [`10.hands-on-step-3-run-it-locally-against-your-branch-2.sh`](ch10-building-data-apps-with-databricks-apps-and-lakebase/10.hands-on-step-3-run-it-locally-against-your-branch-2.sh) | Chapter 10 hands-on, Step 3: Run it locally against your branch |
| [`10.hands-on-step-5-tighten-permissions.sql`](ch10-building-data-apps-with-databricks-apps-and-lakebase/10.hands-on-step-5-tighten-permissions.sql) | Chapter 10 hands-on, Step 5: Tighten permissions |

## Chapter 11: Lakebase for AI Agents

| File | Where in the book |
| --- | --- |
| [`11.3-long-term-memory.sql`](ch11-lakebase-for-ai-agents/11.3-long-term-memory.sql) | Section 11.3 Long-term memory |
| [`11.5-the-action-log-and-idempotent-tool-calls-1.sql`](ch11-lakebase-for-ai-agents/11.5-the-action-log-and-idempotent-tool-calls-1.sql) | Section 11.5 The action log and idempotent tool calls |
| [`11.5-the-action-log-and-idempotent-tool-calls-2.py`](ch11-lakebase-for-ai-agents/11.5-the-action-log-and-idempotent-tool-calls-2.py) | Section 11.5 The action log and idempotent tool calls |
| [`11.hands-on-step-1-install-and-configure.sh`](ch11-lakebase-for-ai-agents/11.hands-on-step-1-install-and-configure.sh) | Chapter 11 hands-on, Step 1: Install and configure |
| [`11.hands-on-step-2-the-agent.py`](ch11-lakebase-for-ai-agents/11.hands-on-step-2-the-agent.py) | Chapter 11 hands-on, Step 2: The agent |
| [`11.hands-on-step-3-talk-to-it-1.py`](ch11-lakebase-for-ai-agents/11.hands-on-step-3-talk-to-it-1.py) | Chapter 11 hands-on, Step 3: Talk to it |
| [`11.hands-on-step-3-talk-to-it-2.py`](ch11-lakebase-for-ai-agents/11.hands-on-step-3-talk-to-it-2.py) | Chapter 11 hands-on, Step 3: Talk to it |
| [`11.hands-on-step-4-look-inside.sql`](ch11-lakebase-for-ai-agents/11.hands-on-step-4-look-inside.sql) | Chapter 11 hands-on, Step 4: Look inside |

## Chapter 12: Hybrid Search Inside Postgres

| File | Where in the book |
| --- | --- |
| [`12.2-lakebase-search-what-it-is-and-how-to-turn-it-on-enabling-it.sql`](ch12-hybrid-search-inside-postgres/12.2-lakebase-search-what-it-is-and-how-to-turn-it-on-enabling-it.sql) | Section 12.2 Lakebase Search: what it is and how to turn it on, "Enabling it" |
| [`12.3-vector-search.sql`](ch12-hybrid-search-inside-postgres/12.3-vector-search.sql) | Section 12.3 Vector search |
| [`12.4-keyword-search-with-bm25.sql`](ch12-hybrid-search-inside-postgres/12.4-keyword-search-with-bm25.sql) | Section 12.4 Keyword search with BM25 |
| [`12.5-hybrid-search-combining-both-rankings.sql`](ch12-hybrid-search-inside-postgres/12.5-hybrid-search-combining-both-rankings.sql) | Section 12.5 Hybrid search: combining both rankings |
| [`12.6-where-embeddings-come-from-pattern-a-compute-in-the-lakeh.sql`](ch12-hybrid-search-inside-postgres/12.6-where-embeddings-come-from-pattern-a-compute-in-the-lakeh.sql) | Section 12.6 Where embeddings come from, "Pattern A: compute in the lakehouse, sync to Lakebase" |
| [`12.hands-on-step-1-enable-search-and-install-the-exten.sql`](ch12-hybrid-search-inside-postgres/12.hands-on-step-1-enable-search-and-install-the-exten.sql) | Chapter 12 hands-on, Step 1: Enable search and install the extensions |
| [`12.hands-on-step-2-create-the-table-and-load-articles.py`](ch12-hybrid-search-inside-postgres/12.hands-on-step-2-create-the-table-and-load-articles.py) | Chapter 12 hands-on, Step 2: Create the table and load articles |
| [`12.hands-on-step-3-build-the-indexes-after-loading.sql`](ch12-hybrid-search-inside-postgres/12.hands-on-step-3-build-the-indexes-after-loading.sql) | Chapter 12 hands-on, Step 3: Build the indexes after loading |
| [`12.hands-on-step-5-give-the-agent-a-search-tool.py`](ch12-hybrid-search-inside-postgres/12.hands-on-step-5-give-the-agent-a-search-tool.py) | Chapter 12 hands-on, Step 5: Give the agent a search tool |

## Chapter 13: Security and Compliance

| File | Where in the book |
| --- | --- |
| [`13.6-protecting-sensitive-data-inside-the-database-views-that-leave-columns-out.sql`](ch13-security-and-compliance/13.6-protecting-sensitive-data-inside-the-database-views-that-leave-columns-out.sql) | Section 13.6 Protecting sensitive data inside the database, "Views that leave columns out" |
| [`13.6-protecting-sensitive-data-inside-the-database-column-level-encryption.sql`](ch13-security-and-compliance/13.6-protecting-sensitive-data-inside-the-database-column-level-encryption.sql) | Section 13.6 Protecting sensitive data inside the database, "Column-level encryption" |
| [`13.7-auditing-who-did-what.sql`](ch13-security-and-compliance/13.7-auditing-who-did-what.sql) | Section 13.7 Auditing who did what |
| [`13.hands-on-step-1-identity.sql`](ch13-security-and-compliance/13.hands-on-step-1-identity.sql) | Chapter 13 hands-on, Step 1: Identity |
| [`13.hands-on-step-2-privileges.sql`](ch13-security-and-compliance/13.hands-on-step-2-privileges.sql) | Chapter 13 hands-on, Step 2: Privileges |

## Chapter 14: Observability, Performance Tuning and Troubleshooting

| File | Where in the book |
| --- | --- |
| [`14.2-telemetry-in-unity-catalog-example-queries.sql`](ch14-observability-performance-tuning-and-troubleshooting/14.2-telemetry-in-unity-catalog-example-queries.sql) | Section 14.2 Telemetry in Unity Catalog, "Example queries" |
| [`14.3-finding-and-explaining-slow-queries-pg-stat-statements.sql`](ch14-observability-performance-tuning-and-troubleshooting/14.3-finding-and-explaining-slow-queries-pg-stat-statements.sql) | Section 14.3 Finding and explaining slow queries, "pg_stat_statements" |
| [`14.3-finding-and-explaining-slow-queries-explain-analyze.sql`](ch14-observability-performance-tuning-and-troubleshooting/14.3-finding-and-explaining-slow-queries-explain-analyze.sql) | Section 14.3 Finding and explaining slow queries, "EXPLAIN ANALYZE" |
| [`14.4-locks-waits-and-long-transactions-what-is-running-now.sql`](ch14-observability-performance-tuning-and-troubleshooting/14.4-locks-waits-and-long-transactions-what-is-running-now.sql) | Section 14.4 Locks, waits and long transactions, "What is running now" |
| [`14.4-locks-waits-and-long-transactions-who-is-blocking-whom.sql`](ch14-observability-performance-tuning-and-troubleshooting/14.4-locks-waits-and-long-transactions-who-is-blocking-whom.sql) | Section 14.4 Locks, waits and long transactions, "Who is blocking whom" |
| [`14.4-locks-waits-and-long-transactions-ending-a-blocker.sql`](ch14-observability-performance-tuning-and-troubleshooting/14.4-locks-waits-and-long-transactions-ending-a-blocker.sql) | Section 14.4 Locks, waits and long transactions, "Ending a blocker" |
| [`14.4-locks-waits-and-long-transactions-preventing-it.sql`](ch14-observability-performance-tuning-and-troubleshooting/14.4-locks-waits-and-long-transactions-preventing-it.sql) | Section 14.4 Locks, waits and long transactions, "Preventing it" |
| [`14.hands-on-step-2-add-load-and-remove-an-index.sql`](ch14-observability-performance-tuning-and-troubleshooting/14.hands-on-step-2-add-load-and-remove-an-index.sql) | Chapter 14 hands-on, Step 2: Add load and remove an index |
| [`14.hands-on-step-6-fix-it.sql`](ch14-observability-performance-tuning-and-troubleshooting/14.hands-on-step-6-fix-it.sql) | Chapter 14 hands-on, Step 6: Fix it |

## Chapter 15: Backups, Recovery and Cost

| File | Where in the book |
| --- | --- |
| [`15.3-point-in-time-restore.sh`](ch15-backups-recovery-and-cost/15.3-point-in-time-restore.sh) | Section 15.3 Point-in-time restore |
| [`15.5-exports-and-disaster-recovery.sh`](ch15-backups-recovery-and-cost/15.5-exports-and-disaster-recovery.sh) | Section 15.5 Exports and disaster recovery |
| [`15.7-seeing-the-bill-in-system-tables.sql`](ch15-backups-recovery-and-cost/15.7-seeing-the-bill-in-system-tables.sql) | Section 15.7 Seeing the bill in system tables |

## Chapter 16: Automation and Migration

| File | Where in the book |
| --- | --- |
| [`16.2-shopstream-s-production-project-in-terraform.tf`](ch16-automation-and-migration/16.2-shopstream-s-production-project-in-terraform.tf) | Section 16.2 ShopStream's production project in Terraform |
| [`16.3-a-branch-for-every-pull-request.yml`](ch16-automation-and-migration/16.3-a-branch-for-every-pull-request.yml) | Section 16.3 A branch for every pull request |
| [`16.4-planning-a-migration-a-third-option-the-built-in-mi.sh`](ch16-automation-and-migration/16.4-planning-a-migration-a-third-option-the-built-in-mi.sh) | Section 16.4 Planning a migration, "A third option: the built-in migration (Beta)" |
| [`16.5-migrating-with-pg-dump.sh`](ch16-automation-and-migration/16.5-migrating-with-pg-dump.sh) | Section 16.5 Migrating with pg_dump |
| [`16.6-migrating-with-logical-replication-on-the-source-rds.sql`](ch16-automation-and-migration/16.6-migrating-with-logical-replication-on-the-source-rds.sql) | Section 16.6 Migrating with logical replication, "On the source (RDS)" |
| [`16.6-migrating-with-logical-replication-prepare-lakebase.sh`](ch16-automation-and-migration/16.6-migrating-with-logical-replication-prepare-lakebase.sh) | Section 16.6 Migrating with logical replication, "Prepare Lakebase" |
| [`16.6-migrating-with-logical-replication-create-the-subscription-in-lak.sql`](ch16-automation-and-migration/16.6-migrating-with-logical-replication-create-the-subscription-in-lak.sql) | Section 16.6 Migrating with logical replication, "Create the subscription (in Lakebase)" |
| [`16.6-migrating-with-logical-replication-watch-it.sql`](ch16-automation-and-migration/16.6-migrating-with-logical-replication-watch-it.sql) | Section 16.6 Migrating with logical replication, "Watch it" |
| [`16.7-validation-and-cutover-1.sql`](ch16-automation-and-migration/16.7-validation-and-cutover-1.sql) | Section 16.7 Validation and cutover |
| [`16.7-validation-and-cutover-2.sql`](ch16-automation-and-migration/16.7-validation-and-cutover-2.sql) | Section 16.7 Validation and cutover |

## Appendix A: Command and SQL cheat sheet

| File | Where in the book |
| --- | --- |
| [`A-python-sdk.py`](appendix-a-cheat-sheet/A-python-sdk.py) | Appendix A, Python SDK |
| [`A-connecting.py`](appendix-a-cheat-sheet/A-connecting.py) | Appendix A, Connecting |
