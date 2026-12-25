-- Mastering Databricks Lakebase, January 2027 edition
-- Section 16.7 Validation and cutover
-- As printed in the book. See ERRATA.md for corrections.

SELECT setval(pg_get_serial_sequence('shop.orders', 'order_id'),
              (SELECT max(order_id) FROM shop.orders));
