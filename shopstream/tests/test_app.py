"""Chapter 10: the loyalty app's routes, against the local database."""
import sys
import pytest

from conftest import ROOT


@pytest.fixture(scope="module")
def client(db_url):
    sys.path.insert(0, str(ROOT / "app"))
    from app import app
    from db import pool
    yield app.test_client()
    pool.close()


def test_customer_lookup_joins_synced_scores(client):
    r = client.get("/api/customers/Customer42@example.com")
    assert r.status_code == 200
    body = r.get_json()
    assert body["customer_id"] == 42 and body["tier"] == "gold"


def test_unknown_customer(client):
    assert client.get("/api/customers/nobody@example.com").status_code == 404


def test_redeem_is_idempotent(client):
    req = {"customer_id": 43, "points": 100, "request_id": "r-001"}
    first = client.post("/api/redeem", json=req)
    assert first.status_code == 200 and first.get_json()["points_left"] == 900
    second = client.post("/api/redeem", json=req)
    assert second.get_json() == {"status": "already processed"}


def test_redeem_refuses_overspend(client):
    r = client.post("/api/redeem", json={"customer_id": 44, "points": 5000, "request_id": "r-002"})
    assert r.status_code == 409


def test_recent_orders(client):
    assert len(client.get("/api/orders/recent").get_json()) == 50
