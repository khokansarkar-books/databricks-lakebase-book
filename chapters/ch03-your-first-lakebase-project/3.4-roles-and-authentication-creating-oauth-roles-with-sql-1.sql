-- Mastering Databricks Lakebase, January 2027 edition
-- Section 3.4 Roles and authentication, "Creating OAuth roles with SQL"
-- As printed in the book. See ERRATA.md for corrections.

CREATE EXTENSION IF NOT EXISTS databricks_auth;

-- A person
SELECT databricks_create_role('liam@shopstream.example', 'USER');

-- A service principal, identified by its application ID
SELECT databricks_create_role('8c01cfb1-62c9-4a09-88a8-e195f4b01b08', 'SERVICE_PRINCIPAL');

-- A group (the name is case-sensitive)
SELECT databricks_create_role('ShopStream Analysts', 'GROUP');

-- See who can log in with OAuth
SELECT * FROM databricks_list_roles;
