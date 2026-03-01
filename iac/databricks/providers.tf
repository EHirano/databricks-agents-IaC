terraform {
  required_providers {
    databricks = {
      source  = "databricks/databricks"
      version = "~> 1.0"
    }
  }
}

provider "databricks" {
  host          = var.databricks_host
  client_id     = var.databricks_client_id
  client_secret = var.databricks_client_secret

  # OAuth M2M authentication (workspace-level). You may also supply credentials via
  # environment variables instead of tfvars if preferred.
}
