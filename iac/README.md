# IaC root module

This root Terraform module wires AWS and Databricks submodules:

- `iac/aws` creates IAM role/policy and references an existing S3 bucket
- `iac/databricks` creates storage credential, external location, catalog/schema, and grants

## Usage

From repository root:

```bash
terraform -chdir=iac init
terraform -chdir=iac plan -var-file=../terraform.tfvars
```

Apply when ready:

```bash
terraform -chdir=iac apply -var-file=../terraform.tfvars
```

## Import existing S3 bucket

Manual action required before apply:

```bash
terraform -chdir=iac import module.aws.aws_s3_bucket.uc_bucket <existing-bucket-name>
```

Replace `<existing-bucket-name>` with your real bucket name.
