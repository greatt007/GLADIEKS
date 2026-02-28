resource "aws_s3_bucket" "csv_bucket" {
  bucket        = "${var.project_name}-csv-storage"
  force_destroy = true

  tags = {
    Name        = "${var.project_name}-csv-storage"
    Environment = var.environment
  }
}

resource "aws_s3_bucket_server_side_encryption_configuration" "csv_encryption" {
  bucket = aws_s3_bucket.csv_bucket.id

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm     = "aws:kms"
      kms_master_key_id = var.kms_key_arn
    }
  }
}

resource "aws_s3_bucket_public_access_block" "csv_bucket_public_access" {
  bucket                  = aws_s3_bucket.csv_bucket.id
  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

resource "aws_s3_bucket_versioning" "csv_versioning" {
  bucket = aws_s3_bucket.csv_bucket.id
  versioning_configuration {
    status = "Enabled"
  }
}

resource "aws_s3_bucket" "parquet_bucket" {
  bucket        = "${var.project_name}-parquet-storage"
  force_destroy = true

  tags = {
    Name        = "${var.project_name}-parquet-storage"
    Environment = var.environment
  }
}

resource "aws_s3_bucket_server_side_encryption_configuration" "parquet_encryption" {
  bucket = aws_s3_bucket.parquet_bucket.id

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm     = "aws:kms"
      kms_master_key_id = var.kms_key_arn
    }
  }
}

resource "aws_s3_bucket_public_access_block" "parquet_bucket_public_access" {
  bucket                  = aws_s3_bucket.parquet_bucket.id
  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

resource "aws_s3_bucket_versioning" "parquet_versioning" {
  bucket = aws_s3_bucket.parquet_bucket.id
  versioning_configuration {
    status = "Enabled"
  }
}