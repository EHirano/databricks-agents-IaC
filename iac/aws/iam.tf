locals {
  uc_prefix_trimmed = trim(var.uc_prefix, "/")
}

data "aws_iam_policy_document" "assume_role_placeholder" {
  statement {
    sid    = "PlaceholderDenyAllUntilDatabricksTrustIsConfigured"
    effect = "Deny"
    principals {
      type        = "*"
      identifiers = ["*"]
    }
    actions = ["sts:AssumeRole"]
  }
}

resource "aws_iam_role" "databricks_uc_role" {
  name               = "databricks_uc_role"
  description        = "Databricks Unity Catalog S3 access role. Update trust policy placeholder before Databricks use."
  assume_role_policy = data.aws_iam_policy_document.assume_role_placeholder.json
}

data "aws_iam_policy_document" "s3_access" {
  statement {
    sid    = "AllowListBucket"
    effect = "Allow"
    actions = [
      "s3:ListBucket"
    ]
    resources = ["arn:aws:s3:::${var.uc_bucket_name}"]
    condition {
      test     = "StringLike"
      variable = "s3:prefix"
      values   = ["${local.uc_prefix_trimmed}/*"]
    }
  }

  statement {
    sid    = "AllowObjectAccess"
    effect = "Allow"
    actions = [
      "s3:GetObject",
      "s3:PutObject",
      "s3:DeleteObject"
    ]
    resources = ["arn:aws:s3:::${var.uc_bucket_name}/${local.uc_prefix_trimmed}/*"]
  }
}

resource "aws_iam_policy" "databricks_uc_policy" {
  name   = "databricks_uc_policy"
  policy = data.aws_iam_policy_document.s3_access.json
}

resource "aws_iam_role_policy_attachment" "attach_uc_policy" {
  role       = aws_iam_role.databricks_uc_role.name
  policy_arn = aws_iam_policy.databricks_uc_policy.arn
}
