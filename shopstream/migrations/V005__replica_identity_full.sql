-- Section 9.4: Lakebase Change Data Feed needs full before-images on every shop table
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
