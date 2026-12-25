-- Section 16.7: replication does not copy sequences. Reset each identity column after cutover.
SELECT setval(pg_get_serial_sequence('shop.customers', 'customer_id'),
              (SELECT coalesce(max(customer_id), 1) FROM shop.customers));
SELECT setval(pg_get_serial_sequence('shop.orders', 'order_id'),
              (SELECT coalesce(max(order_id), 1) FROM shop.orders));
