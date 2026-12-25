# Mastering Databricks Lakebase, January 2027 edition
# Section 10.5 Building the app, "app.py: the routes"
# As printed in the book. See ERRATA.md for corrections.

from flask import Flask, request, jsonify
from psycopg.rows import dict_row
from db import pool

app = Flask(__name__)

def acting_user():
    # Databricks Apps forwards the signed-in user's email in this header
    return request.headers.get("X-Forwarded-Email", "local-dev")

@app.get("/api/customers/<email>")
def customer(email):
    with pool.connection() as conn:
        row = conn.cursor(row_factory=dict_row).execute("""
            SELECT c.customer_id, c.full_name, l.points,
                   coalesce(s.loyalty_tier, c.loyalty_tier) AS tier,
                   s.churn_risk
            FROM   shop.customers c
            JOIN   shop.loyalty_accounts l USING (customer_id)
            LEFT   JOIN serving.customer_scores_synced s USING (customer_id)
            WHERE  c.email = lower(%s)""", (email,)).fetchone()
    return (jsonify(row), 200) if row else (jsonify(error="not found"), 404)

@app.post("/api/redeem")
def redeem():
    body = request.get_json()
    customer_id, points, key = body["customer_id"], int(body["points"]), body["request_id"]
    with pool.connection() as conn, conn.transaction():
        done = conn.execute(
            "SELECT 1 FROM shop.loyalty_ledger WHERE reason = %s", (f"redeem:{key}",)
        ).fetchone()
        if done:
            return jsonify(status="already processed"), 200
        updated = conn.execute("""
            UPDATE shop.loyalty_accounts
            SET    points = points - %s, updated_at = now()
            WHERE  customer_id = %s AND points >= %s
            RETURNING points""", (points, customer_id, points)).fetchone()
        if not updated:
            return jsonify(error="not enough points"), 409
        conn.execute("""
            INSERT INTO shop.loyalty_ledger (customer_id, delta, reason, acted_by)
            VALUES (%s, %s, %s, %s)""",
            (customer_id, -points, f"redeem:{key}", acting_user()))
    return jsonify(points_left=updated[0]), 200

@app.get("/api/orders/recent")
def recent_orders():
    with pool.connection() as conn:
        rows = conn.cursor(row_factory=dict_row).execute("""
            SELECT public_id, customer_id, status, total_amount, placed_at
            FROM   shop.orders
            ORDER  BY placed_at DESC
            LIMIT  50""").fetchall()
    return jsonify(rows)
