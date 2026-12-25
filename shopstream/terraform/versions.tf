terraform {
  required_providers {
    databricks = {
      source  = "databricks/databricks"
      version = ">= 1.145.0"   # Lakebase resources are generally available from 1.145.0
    }
  }
}

provider "databricks" {
  # Reads DATABRICKS_HOST and your CLI profile or a service principal's credentials
}
