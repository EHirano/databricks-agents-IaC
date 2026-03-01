output "storage_credential_name" {
  value       = databricks_storage_credential.uc_credential.name
  description = "Databricks storage credential name"
}

output "external_location_name" {
  value       = databricks_external_location.uc_external_location.name
  description = "External location name"
}

output "catalog_name" {
  value       = databricks_catalog.dev_catalog.name
  description = "Unity Catalog name"
}

output "schema_name" {
  value       = databricks_schema.example_schema.name
  description = "Unity Catalog schema name"
}
