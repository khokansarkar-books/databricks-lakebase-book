-- Section 16.6: in Lakebase, as a member of databricks_superuser
CREATE SUBSCRIPTION shop_sub
CONNECTION 'host=orders.abc123.us-east-1.rds.amazonaws.com port=5432 dbname=orders
            user=replication_user password=... sslmode=verify-full sslrootcert=system'
PUBLICATION shop_pub;
