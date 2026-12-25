-- Mastering Databricks Lakebase, January 2027 edition
-- Section 10.6 Least-privilege database access
-- As printed in the book. See ERRATA.md for corrections.

-- Look up the app's role name: the app's DATABRICKS_CLIENT_ID
SELECT * FROM databricks_list_roles;

GRANT USAGE ON SCHEMA shop, serving TO "<app-client-id>";

GRANT SELECT          ON shop.customers, shop.orders TO "<app-client-id>";
GRANT SELECT, UPDATE  ON shop.loyalty_accounts          TO "<app-client-id>";
GRANT SELECT, INSERT  ON shop.loyalty_ledger            TO "<app-client-id>";
GRANT USAGE           ON SEQUENCE shop.loyalty_ledger_entry_id_seq TO "<app-client-id>";
GRANT SELECT          ON serving.customer_scores_synced TO "<app-client-id>";
