output "s3_bucket_name" {
  description = "Name of the S3 bucket used for the Terraform remote state backend"
  value       = aws_s3_bucket.tfstate.bucket
}