-- Section 16.6: on the source (Amazon RDS for PostgreSQL)
-- Parameter group: rds.logical_replication = 1, then reboot

CREATE ROLE replication_user LOGIN PASSWORD '...';
GRANT rds_replication TO replication_user;
GRANT USAGE ON SCHEMA shop TO replication_user;
GRANT SELECT ON ALL TABLES IN SCHEMA shop TO replication_user;

CREATE PUBLICATION shop_pub FOR TABLE shop.orders, shop.order_items, shop.customers;
