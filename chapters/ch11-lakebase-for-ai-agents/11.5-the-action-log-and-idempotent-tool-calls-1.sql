-- Mastering Databricks Lakebase, January 2027 edition
-- Section 11.5 The action log and idempotent tool calls
-- As printed in the book. See ERRATA.md for corrections.

CREATE TABLE agent.actions (
    action_id    BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    tool_call_id TEXT NOT NULL UNIQUE,          -- the model's ID for this call
    thread_id    TEXT NOT NULL,
    tool         TEXT NOT NULL,
    customer_id  BIGINT,
    arguments    JSONB NOT NULL,
    result       JSONB,
    created_at   TIMESTAMPTZ NOT NULL DEFAULT now()
);
