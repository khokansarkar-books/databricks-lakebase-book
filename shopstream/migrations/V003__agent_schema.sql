-- Sections 11.3 and 11.5: the support agent's long-term memory and action log.
-- The LangGraph checkpoint tables are created by the agent itself (checkpointer.setup()).
CREATE SCHEMA IF NOT EXISTS agent;

CREATE TABLE agent.customer_memories (
    memory_id     BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    customer_id   BIGINT NOT NULL REFERENCES shop.customers ON DELETE CASCADE,
    kind          TEXT NOT NULL CHECK (kind IN ('preference', 'issue', 'fact')),
    content       TEXT NOT NULL CHECK (length(content) <= 500),
    source_thread TEXT,
    created_at    TIMESTAMPTZ NOT NULL DEFAULT now(),
    expires_at    TIMESTAMPTZ
);

CREATE INDEX customer_memories_lookup
    ON agent.customer_memories (customer_id, created_at DESC);

CREATE TABLE agent.actions (
    action_id    BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    tool_call_id TEXT NOT NULL UNIQUE,
    thread_id    TEXT NOT NULL,
    tool         TEXT NOT NULL,
    customer_id  BIGINT,
    arguments    JSONB NOT NULL,
    result       JSONB,
    created_at   TIMESTAMPTZ NOT NULL DEFAULT now()
);
