-- Mastering Databricks Lakebase, January 2027 edition
-- Section 11.3 Long-term memory
-- As printed in the book. See ERRATA.md for corrections.

CREATE SCHEMA IF NOT EXISTS agent;

CREATE TABLE agent.customer_memories (
    memory_id    BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    customer_id  BIGINT NOT NULL REFERENCES shop.customers ON DELETE CASCADE,
    kind         TEXT NOT NULL CHECK (kind IN ('preference', 'issue', 'fact')),
    content      TEXT NOT NULL CHECK (length(content) <= 500),
    source_thread TEXT,                       -- the conversation it came from
    created_at   TIMESTAMPTZ NOT NULL DEFAULT now(),
    expires_at   TIMESTAMPTZ
);

CREATE INDEX customer_memories_lookup
    ON agent.customer_memories (customer_id, created_at DESC);
