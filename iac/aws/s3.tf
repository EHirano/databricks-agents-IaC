resource "aws_s3_bucket" "uc_bucket" {
  bucket = var.uc_bucket_name
}

resource "aws_s3_bucket_public_access_block" "uc_block" {
  bucket = aws_s3_bucket.uc_bucket.id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

resource "aws_s3_bucket_server_side_encryption_configuration" "uc_sse" {
  bucket = aws_s3_bucket.uc_bucket.id

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
}
