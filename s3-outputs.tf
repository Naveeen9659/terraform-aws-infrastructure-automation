output "application_s3_bucket_name" {
  description = "Name of the private application S3 bucket"
  value       = aws_s3_bucket.app.bucket
}
