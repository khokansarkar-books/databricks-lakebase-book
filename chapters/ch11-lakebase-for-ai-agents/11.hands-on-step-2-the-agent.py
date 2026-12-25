# Mastering Databricks Lakebase, January 2027 edition
# Chapter 11 hands-on, Step 2: The agent
# As printed in the book. See ERRATA.md for corrections.

from psycopg.rows import dict_row
from psycopg_pool import ConnectionPool
from langchain_core.tools import tool
from langgraph.checkpoint.postgres import PostgresSaver
from langgraph.prebuilt import create_react_agent
from databricks_langchain import ChatDatabricks
from db import OAuthConnection

# Checkpoint tables go in the agent schema
pool = ConnectionPool(
    conninfo="sslmode=require options='-c search_path=agent,public'",
    connection_class=OAuthConnection,
    kwargs={"autocommit": True, "prepare_threshold": 0, "row_factory": dict_row},
    min_size=1, max_size=5, open=True,
)
checkpointer = PostgresSaver(pool)
checkpointer.setup()                         # creates the checkpoint tables once

@tool
def get_customer(email: str) -> dict:
    """Look up a ShopStream customer's profile, points and tier by email."""
    with pool.connection() as conn:
        return conn.execute("""
            SELECT c.customer_id, c.full_name, l.points, c.loyalty_tier
            FROM   shop.customers c JOIN shop.loyalty_accounts l USING (customer_id)
            WHERE  c.email = lower(%s)""", (email,)).fetchone() or {"error": "not found"}

@tool
def remember(customer_id: int, kind: str, content: str) -> str:
    """Save a short fact about a customer for future conversations.
    kind is one of: preference, issue, fact."""
    with pool.connection() as conn:
        conn.execute("""
            INSERT INTO agent.customer_memories (customer_id, kind, content)
            VALUES (%s, %s, %s)""", (customer_id, kind, content[:500]))
    return "saved"

@tool
def recall(customer_id: int) -> list:
    """Load what we remember about a customer."""
    with pool.connection() as conn:
        return conn.execute("""
            SELECT kind, content, created_at FROM agent.customer_memories
            WHERE  customer_id = %s AND (expires_at IS NULL OR expires_at > now())
            ORDER  BY created_at DESC LIMIT 20""", (customer_id,)).fetchall()

agent = create_react_agent(
    model=ChatDatabricks(endpoint="<your chat model serving endpoint>"),
    tools=[get_customer, remember, recall],
    checkpointer=checkpointer,
    prompt=("You are ShopStream's support assistant. Look customers up before answering. "
            "Recall what we know about them. Save short, useful facts with remember. "
            "Never save payment details or passwords."),
)
