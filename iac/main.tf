module "aws" {
  source = "./aws"

  aws_region                 = var.aws_region
  uc_bucket_name             = var.uc_bucket_name
  uc_prefix                  = var.uc_prefix
  databricks_aws_account_id  = var.databricks_aws_account_id
}

module "databricks" {
  source = "./databricks"

  databricks_host          = var.databricks_host
  databricks_client_id     = var.databricks_client_id
  databricks_client_secret = var.databricks_client_secret

  iam_role_arn          = module.aws.databricks_uc_role_arn
  uc_bucket_name        = var.uc_bucket_name
  uc_prefix             = var.uc_prefix
  catalog_name          = var.catalog_name
  schema_name           = var.schema_name
  data_engineers_group  = var.data_engineers_group
}
