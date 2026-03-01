output "uc_bucket_arn" {
  description = "UC bucket ARN"
  value       = module.aws.uc_bucket_arn
}

output "databricks_uc_role_arn" {
  description = "IAM role ARN assumed by Databricks"
  value       = module.aws.databricks_uc_role_arn
}

output "storage_credential_name" {
  description = "Databricks storage credential name"
  value       = module.databricks.storage_credential_name
}

output "external_location_name" {
  description = "Databricks external location name"
  value       = module.databricks.external_location_name
}
