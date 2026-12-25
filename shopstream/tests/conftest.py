"""Tests that run against a plain Postgres (16 or later), no Databricks workspace needed.

    export TEST_DATABASE_URL=postgresql://postgres@localhost:5432/shopstream_test
    pytest tests/

The database is wiped (schemas shop, agent and serving) at the start of the run.
Lakebase-only features (OAuth, synced tables, Lakebase Search, Change Data Feed) are not tested here.
"""
import os
import pathlib
import subprocess
import psycopg
import pytest

ROOT = pathlib.Path(__file__).resolve().parents[1]
URL = os.environ.get("TEST_DATABASE_URL")


def run_sql_file(url, path):
    subprocess.run(["psql", url, "-v", "ON_ERROR_STOP=1", "-q", "-f", str(path)], check=True)


@pytest.fixture(scope="session")
def db_url():
    if not URL:
        pytest.skip("TEST_DATABASE_URL is not set")
    with psycopg.connect(URL, autocommit=True) as conn:
        conn.execute("DROP SCHEMA IF EXISTS agent, serving, shop CASCADE")
    for f in sorted((ROOT / "migrations").glob("V*.sql")):
        run_sql_file(URL, f)
    run_sql_file(URL, ROOT / "data" / "sample_data.sql")
    # A stand-in for the synced table that Chapter 8 creates from the lakehouse
    with psycopg.connect(URL, autocommit=True) as conn:
        conn.execute("""
            CREATE SCHEMA serving;
            CREATE TABLE serving.customer_scores_synced (
                customer_id  BIGINT PRIMARY KEY,
                loyalty_tier TEXT,
                churn_risk   NUMERIC(4, 3),
                updated_at   TIMESTAMPTZ);
            INSERT INTO serving.customer_scores_synced VALUES (42, 'gold', 0.731, now());""")
    os.environ["DATABASE_URL"] = URL
    return URL


@pytest.fixture
def conn(db_url):
    with psycopg.connect(db_url, autocommit=True) as c:
        yield c
