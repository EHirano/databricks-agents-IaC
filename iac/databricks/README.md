# Databricks Unity Catalog Terraform module

This folder contains Terraform code to create Databricks Unity Catalog resources:

- `databricks_storage_credential` that references an AWS IAM role
- `databricks_external_location` pointing to the S3 bucket/prefix
- `databricks_catalog` and `databricks_schema`
- Minimal grants example for a `data_engineers` group

Usage
-----

1. Ensure the AWS side is applied (or the IAM role ARN is available). Set
   `iam_role_arn` to the role produced by the AWS module.

2. Provide your Databricks host and OAuth client credentials via a tfvars file or environment.

Example run (from repo root):

```bash
terraform -chdir=iac init
terraform -chdir=iac plan -var-file=../terraform.tfvars
terraform -chdir=iac apply -var-file=../terraform.tfvars
```

Notes
-----

- The provider in this example uses OAuth client credentials
  (`databricks_client_id` and `databricks_client_secret`).
- The `databricks_permissions` resources below are examples. Some workspaces
  require principal UUIDs or different permission resource names depending on
  provider version — adjust as necessary.
