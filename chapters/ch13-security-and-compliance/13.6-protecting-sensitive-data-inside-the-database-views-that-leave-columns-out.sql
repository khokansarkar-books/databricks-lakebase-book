-- Mastering Databricks Lakebase, January 2027 edition
-- Section 13.6 Protecting sensitive data inside the database, "Views that leave columns out"
-- As printed in the book. See ERRATA.md for corrections.

CREATE VIEW shop.customers_support AS
SELECT customer_id,
       full_name,
       regexp_replace(email, '(^.).*(@.*$)', '\1***\2') AS email_masked,
       loyalty_tier
FROM   shop.customers;

REVOKE SELECT ON shop.customers FROM support_analysts;
GRANT  SELECT ON shop.customers_support TO support_analysts;
