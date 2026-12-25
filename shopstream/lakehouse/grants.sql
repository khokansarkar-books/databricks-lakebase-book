-- Section 7.5: let analysts read live orders through Unity Catalog.
GRANT USE CATALOG ON CATALOG shopstream_live TO `shopstream-analysts`;
GRANT USE SCHEMA  ON SCHEMA  shopstream_live.shop TO `shopstream-analysts`;
GRANT SELECT      ON TABLE   shopstream_live.shop.orders TO `shopstream-analysts`;
