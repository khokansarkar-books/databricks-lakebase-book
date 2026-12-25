-- Section 10.6 and hands-on Step 5: least privilege for the app's Postgres role.
-- Replace <app-client-id> with the app's DATABRICKS_CLIENT_ID (see databricks_list_roles).
GRANT USAGE ON SCHEMA shop, serving TO "<app-client-id>";

GRANT SELECT          ON shop.customers, shop.orders TO "<app-client-id>";
GRANT SELECT, UPDATE  ON shop.loyalty_accounts          TO "<app-client-id>";
GRANT SELECT, INSERT  ON shop.loyalty_ledger            TO "<app-client-id>";
GRANT USAGE           ON SEQUENCE shop.loyalty_ledger_entry_id_seq TO "<app-client-id>";
GRANT SELECT          ON serving.customer_scores_synced TO "<app-client-id>";

REVOKE CREATE ON DATABASE databricks_postgres FROM "<app-client-id>";
