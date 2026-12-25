-- Section 13.6: support analysts see customers with masked email addresses.
-- Grant it to your own support role after this migration, for example:
--   REVOKE SELECT ON shop.customers FROM support_analysts;
--   GRANT  SELECT ON shop.customers_support TO support_analysts;
CREATE OR REPLACE VIEW shop.customers_support AS
SELECT customer_id,
       full_name,
       regexp_replace(email, '(^.).*(@.*$)', '\1***\2') AS email_masked,
       loyalty_tier
FROM   shop.customers;
