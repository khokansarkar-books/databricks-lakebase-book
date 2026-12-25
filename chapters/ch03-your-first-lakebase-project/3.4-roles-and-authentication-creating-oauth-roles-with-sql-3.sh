# Mastering Databricks Lakebase, January 2027 edition
# Section 3.4 Roles and authentication, "Creating OAuth roles with SQL"
# As printed in the book. See ERRATA.md for corrections.

databricks postgres create-role projects/shopstream/branches/production \
  --role-id analysts \
  --json '{"spec": {"identity_type": "GROUP", "postgres_role": "ShopStream Analysts"}}'
