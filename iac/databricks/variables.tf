variable "databricks_host" {
  description = "Databricks workspace host (e.g. https://<workspace>.cloud.databricks.com)"
  type        = string
}

variable "databricks_client_id" {
  description = "Databricks OAuth client ID"
  type        = string
  sensitive   = true
}

variable "databricks_client_secret" {
  description = "Databricks OAuth client secret"
  type        = string
  sensitive   = true
}

variable "iam_role_arn" {
  description = "IAM role ARN that Databricks will assume to access S3"
  type        = string
}

variable "uc_bucket_name" {
  description = "S3 bucket name used by the external location"
  type        = string
}

variable "uc_prefix" {
  description = "Prefix inside the bucket used for UC"
  type        = string
  default     = "dev/"
}

variable "catalog_name" {
  description = "Unity Catalog catalog name"
  type        = string
  default     = "dev_catalog"
}

variable "schema_name" {
  description = "Unity Catalog schema name"
  type        = string
  default     = "example_schema"
}

variable "data_engineers_group" {
  description = "Principal (group) to grant minimal privileges to (e.g. data_engineers)"
  type        = string
  default     = "data_engineers"
}
