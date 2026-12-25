-- Mastering Databricks Lakebase, January 2027 edition
-- Chapter 11 hands-on, Step 4: Look inside
-- As printed in the book. See ERRATA.md for corrections.

-- Short-term memory: checkpoints for the thread
SELECT thread_id, count(*) AS checkpoints
FROM   agent.checkpoints
GROUP  BY thread_id;

-- Long-term memory: what the agent chose to save
SELECT kind, content, created_at
FROM   agent.customer_memories
WHERE  customer_id = 42;
