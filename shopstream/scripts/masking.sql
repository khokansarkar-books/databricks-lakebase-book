-- Section 5.6: run on the masked-base branch after every reset.
-- Developer branches are created from masked-base, never from production.
UPDATE shop.customers
SET    email     = 'customer' || customer_id || '@example.com',
       full_name = 'Customer ' || customer_id;

UPDATE shop.orders
SET    idempotency_key = NULL;
