# Section 11.5: an idempotent tool call. The UNIQUE constraint on agent.actions.tool_call_id
# makes a retried call return the first result instead of crediting the points twice.
# One addition to the printed fragment: the Jsonb import.
from psycopg.types.json import Jsonb


def credit_points(conn, tool_call_id, thread_id, customer_id, points, reason):
    if not 0 < points <= 500:
        return {"error": "points must be between 1 and 500"}
    with conn.transaction():
        logged = conn.execute("""
            INSERT INTO agent.actions (tool_call_id, thread_id, tool, customer_id, arguments)
            VALUES (%s, %s, 'credit_points', %s, %s)
            ON CONFLICT (tool_call_id) DO NOTHING
            RETURNING action_id""",
            (tool_call_id, thread_id, customer_id,
             Jsonb({"points": points, "reason": reason}))).fetchone()
        if logged is None:                      # a retry of a call already made
            return conn.execute("SELECT result FROM agent.actions WHERE tool_call_id = %s",
                                (tool_call_id,)).fetchone()[0]
        balance = conn.execute("""
            UPDATE shop.loyalty_accounts SET points = points + %s, updated_at = now()
            WHERE customer_id = %s RETURNING points""", (points, customer_id)).fetchone()[0]
        conn.execute("""
            INSERT INTO shop.loyalty_ledger (customer_id, delta, reason, acted_by)
            VALUES (%s, %s, %s, 'support-agent')""",
            (customer_id, points, f"goodwill:{tool_call_id}"))
        result = {"new_balance": balance}
        conn.execute("UPDATE agent.actions SET result = %s WHERE action_id = %s",
                     (Jsonb(result), logged[0]))
    return result
