"""Section 11.5: credit_points is safe to retry."""
import sys
from conftest import ROOT

sys.path.insert(0, str(ROOT / "agent"))
from tools import credit_points  # noqa: E402


def test_credit_points_once_per_tool_call(conn):
    before = conn.execute("SELECT points FROM shop.loyalty_accounts WHERE customer_id = 45").fetchone()[0]
    first = credit_points(conn, "call-1", "ticket-1001", 45, 200, "damaged parcel")
    retry = credit_points(conn, "call-1", "ticket-1001", 45, 200, "damaged parcel")
    assert first == retry == {"new_balance": before + 200}
    assert conn.execute("SELECT count(*) FROM agent.actions WHERE tool_call_id = 'call-1'").fetchone()[0] == 1


def test_credit_points_limit(conn):
    assert "error" in credit_points(conn, "call-2", "t", 45, 900, "too much")
