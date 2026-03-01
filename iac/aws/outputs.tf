output "uc_bucket_arn" {
  description = "ARN of the UC S3 bucket"
  value       = aws_s3_bucket.uc_bucket.arn
}

output "databricks_uc_role_arn" {
  description = "IAM role ARN for Databricks to assume"
  value       = aws_iam_role.databricks_uc_role.arn
}
