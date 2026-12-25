-- Mastering Databricks Lakebase, January 2027 edition
-- Section 16.6 Migrating with logical replication, "Create the subscription (in Lakebase)"
-- As printed in the book. See ERRATA.md for corrections.

CREATE SUBSCRIPTION shop_sub
CONNECTION 'host=orders.abc123.us-east-1.rds.amazonaws.com port=5432 dbname=orders
            user=replication_user password=... sslmode=verify-full sslrootcert=system'
PUBLICATION shop_pub;
