# Mastering Databricks Lakebase, January 2027 edition
# Section 16.2 ShopStream's production project in Terraform
# As printed in the book. See ERRATA.md for corrections.

resource "databricks_postgres_project" "shop" {
  project_id = "shopstream"
  spec = {
    pg_version   = 17
    display_name = "ShopStream"
    default_endpoint_settings = {
      autoscaling_limit_min_cu = 0.5
      autoscaling_limit_max_cu = 4.0
      suspend_timeout_duration = "300s"   # dev branches sleep after 5 minutes
    }
  }
}

resource "databricks_postgres_branch" "production" {
  branch_id        = "production"
  parent           = databricks_postgres_project.shop.name
  replace_existing = true
  spec = {
    no_expiry    = true
    is_protected = !var.unprotect_for_destroy
  }
}

# HA production compute: never suspends, a standby for failover,
# and a readable secondary
resource "databricks_postgres_endpoint" "primary" {
  endpoint_id      = "primary"
  parent           = databricks_postgres_branch.production.name
  replace_existing = true
  spec = {
    endpoint_type            = "ENDPOINT_TYPE_READ_WRITE"
    autoscaling_limit_min_cu = 4.0
    autoscaling_limit_max_cu = 16.0
    no_suspension            = true
    group = {
      min                         = 2
      max                         = 2
      enable_readable_secondaries = true
    }
  }
}

resource "databricks_postgres_role" "loyalty_app" {
  role_id = "loyalty-app"
  parent  = databricks_postgres_branch.production.name
  spec = {
    identity_type = "SERVICE_PRINCIPAL"
    postgres_role = var.loyalty_app_sp_id
    auth_method   = "LAKEBASE_OAUTH_V1"
  }
  depends_on = [databricks_postgres_endpoint.primary]
}

resource "databricks_postgres_database" "shop" {
  database_id = "shop"
  parent      = databricks_postgres_branch.production.name
  spec = {
    postgres_database = "shop"
    role              = databricks_postgres_role.loyalty_app.name
  }
}

resource "databricks_postgres_catalog" "shop" {
  catalog_id = "shopstream_pg"
  spec = {
    postgres_database = databricks_postgres_database.shop.status.postgres_database
    branch            = databricks_postgres_branch.production.name
  }
}
