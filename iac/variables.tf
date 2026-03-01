variable "aws_region" {
  description = "AWS region"
  type        = string
}

variable "uc_bucket_name" {
  description = "Existing S3 bucket name"
  type        = string
}

variable "uc_prefix" {
  description = "Bucket prefix used by Databricks external location"
  type        = string
  default     = "dev/"
}

variable "databricks_aws_account_id" {
  description = "AWS account ID used by Databricks to assume IAM role"
  type        = string
}

variable "databricks_host" {
  description = "Databricks workspace host"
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

variable "catalog_name" {
  description = "Unity Catalog catalog"
  type        = string
  default     = "dev_catalog"
}

variable "schema_name" {
  description = "Unity Catalog schema"
  type        = string
  default     = "example_schema"
}

variable "data_engineers_group" {
  description = "Databricks group principal for grants"
  type        = string
  default     = "data_engineers"
}
