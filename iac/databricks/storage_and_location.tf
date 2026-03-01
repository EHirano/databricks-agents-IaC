/*
  Storage credential using the AWS IAM role created in the AWS module.
*/

resource "databricks_storage_credential" "uc_credential" {
  name = "databricks_uc_credential"

  aws_iam_role {
    role_arn = var.iam_role_arn
  }

  comment = "Storage credential for Unity Catalog (backed by an AWS IAM role)"
}

resource "databricks_external_location" "uc_external_location" {
  name                    = "uc_external_location"
  url                     = "s3a://${var.uc_bucket_name}/${var.uc_prefix}"
  storage_credential_name = databricks_storage_credential.uc_credential.name
  comment                 = "External location for Unity Catalog pointing to S3"
}
