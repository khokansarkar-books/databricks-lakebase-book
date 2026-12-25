-- Mastering Databricks Lakebase, January 2027 edition
-- Section 9.4 Setting it up, "Step 1: Set replica identity"
-- As printed in the book. See ERRATA.md for corrections.

DO $$
DECLARE t record;
BEGIN
  FOR t IN
    SELECT table_schema, table_name
    FROM   information_schema.tables
    WHERE  table_schema = 'shop' AND table_type = 'BASE TABLE'
  LOOP
    EXECUTE format('ALTER TABLE %I.%I REPLICA IDENTITY FULL;', t.table_schema, t.table_name);
  END LOOP;
END $$;
