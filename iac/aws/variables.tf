variable "aws_region" {
  description = "AWS region for S3 and IAM resources."
  type        = string
  default     = "us-west-2"
}

variable "uc_bucket_name" {
  description = "Name of the pre-existing S3 bucket used for Unity Catalog storage."
  type        = string
}

variable "uc_prefix" {
  description = "Prefix inside the bucket for Unity Catalog data access policy."
  type        = string
  default     = "uc/"
}
