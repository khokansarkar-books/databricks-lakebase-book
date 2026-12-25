-- Chapter 11, hands-on Step 4: look inside the agent's memory
SELECT thread_id, count(*) AS checkpoints
FROM   agent.checkpoints
GROUP  BY thread_id;

SELECT kind, content, created_at
FROM   agent.customer_memories
WHERE  customer_id = 42;
