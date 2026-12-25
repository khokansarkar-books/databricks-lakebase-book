import psycopg
import pytest

from conftest import ROOT, run_sql_file


def test_sample_data_counts(conn):
    assert conn.execute("SELECT count(*) FROM shop.customers").fetchone()[0] == 50_000
    assert conn.execute("SELECT count(*) FROM shop.loyalty_accounts").fetchone()[0] == 50_000
    assert conn.execute("SELECT count(*) FROM shop.orders").fetchone()[0] == 500_000
    statuses = {r[0] for r in conn.execute("SELECT DISTINCT status FROM shop.orders")}
    assert statuses == {"placed", "paid", "shipped", "delivered"}


@pytest.mark.parametrize("sql", [
    "UPDATE shop.loyalty_accounts SET points = -1 WHERE customer_id = 1",
    "INSERT INTO shop.customers (email, full_name) VALUES ('Mixed@Case.com', 'X')",
    "INSERT INTO shop.orders (customer_id, total_amount, status) VALUES (1, 10, 'lost')",
])
def test_constraints_reject_bad_rows(conn, sql):
    """Chapter 4, hands-on Step 5: each statement must fail."""
    with pytest.raises(psycopg.errors.CheckViolation):
        conn.execute(sql)


def test_redeem_cannot_double_spend(conn):
    """Section 4.7 (A4): the conditional UPDATE refuses to go below zero."""
    with conn.transaction():
        conn.execute("UPDATE shop.loyalty_accounts SET points = 400 WHERE customer_id = 7")
    row = conn.execute("""
        UPDATE shop.loyalty_accounts SET points = points - 500, updated_at = now()
        WHERE customer_id = 7 AND points >= 500 RETURNING points""").fetchone()
    assert row is None


def test_idempotency_key(conn):
    """Section 4.7: a retried checkout with the same key places no second order."""
    sql = """INSERT INTO shop.orders (customer_id, total_amount, idempotency_key)
             VALUES (1042, 129.00, 'checkout-7f3a9c')
             ON CONFLICT (idempotency_key) DO NOTHING RETURNING order_id"""
    assert conn.execute(sql).fetchone() is not None
    assert conn.execute(sql).fetchone() is None


def test_order_history_uses_a2_index(conn):
    """Chapter 4, hands-on Step 4: an Index Only Scan on orders_customer_recent, no sort."""
    plan = "\n".join(r[0] for r in conn.execute("""
        EXPLAIN SELECT public_id, status, total_amount, placed_at
        FROM shop.orders WHERE customer_id = 1042
        ORDER BY placed_at DESC LIMIT 20"""))
    assert "Index Only Scan using orders_customer_recent" in plan


def test_replica_identity_full(conn):
    """Section 9.4: every shop table has REPLICA IDENTITY FULL ('f')."""
    rows = conn.execute("""
        SELECT c.relname, c.relreplident FROM pg_class c
        JOIN pg_namespace n ON n.oid = c.relnamespace
        WHERE n.nspname = 'shop' AND c.relkind = 'r'""").fetchall()
    assert rows and all(r[1] == "f" for r in rows)


def test_support_view_masks_email(conn):
    email = conn.execute(
        "SELECT email_masked FROM shop.customers_support WHERE customer_id = 42").fetchone()[0]
    assert email == "c***@example.com"


def test_restore_inserts_into_identity_column(conn):
    """Section 15.3 as corrected: OVERRIDING SYSTEM VALUE puts lost orders back with their IDs."""
    with conn.transaction():
        conn.execute("CREATE TEMP TABLE orders_lost AS SELECT * FROM shop.orders WHERE order_id <= 3")
        conn.execute("DELETE FROM shop.orders WHERE order_id <= 3")
        n = conn.execute("""INSERT INTO shop.orders OVERRIDING SYSTEM VALUE
                            SELECT * FROM orders_lost ON CONFLICT (order_id) DO NOTHING""").rowcount
    assert n == 3


def test_ops_and_migration_sql_run(db_url, tmp_path):
    """The validation and sequence-reset scripts run against the ShopStream schema."""
    run_sql_file(db_url, ROOT / "migration" / "05_validate.sql")
    run_sql_file(db_url, ROOT / "migration" / "06_reset_sequences.sql")
