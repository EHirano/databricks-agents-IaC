# AWS Phase 1 (S3 + IAM only)

This directory is a standalone Terraform root for AWS-only phase 1:

- Manage an existing S3 bucket (import required).
- Enforce S3 public access block.
- Enforce default bucket encryption (SSE-S3 / `AES256`).
- Create an IAM role for Databricks Unity Catalog with a placeholder trust policy.
- Create and attach a least-privilege IAM policy scoped to `uc/*`.

## Prerequisites

From repo root, create `terraform.tfvars` from `terraform.tfvars.example` and set AWS values.

## Commands

Run from repo root:

```bash
terraform -chdir=iac/aws init
```

Import the existing S3 bucket (required):

```bash
terraform -chdir=iac/aws import -var-file=../../terraform.tfvars aws_s3_bucket.uc_bucket dbx-agents-iac
```

Import related bucket settings if they already exist outside Terraform (recommended):

```bash
terraform -chdir=iac/aws import -var-file=../../terraform.tfvars aws_s3_bucket_public_access_block.uc_block dbx-agents-iac
terraform -chdir=iac/aws import -var-file=../../terraform.tfvars aws_s3_bucket_server_side_encryption_configuration.uc_sse dbx-agents-iac
```

Plan and apply:

```bash
terraform -chdir=iac/aws plan -var-file=../../terraform.tfvars
terraform -chdir=iac/aws apply -var-file=../../terraform.tfvars
```

## Placeholder You Must Update Later (Databricks Phase)

The IAM role trust policy is intentionally a deny-all placeholder in `iac/aws/iam.tf`.
Before Databricks can assume this role, replace it with the Databricks trust relationship (Databricks AWS account principal and optional external ID condition).
