output "csv_bucket_name" {
  value = aws_s3_bucket.csv_bucket.id
}

output "csv_bucket_arn" {
  value = aws_s3_bucket.csv_bucket.arn
}

output "parquet_bucket_name" {
  value = aws_s3_bucket.parquet_bucket.id
}

output "parquet_bucket_arn" {
  value = aws_s3_bucket.parquet_bucket.arn
}