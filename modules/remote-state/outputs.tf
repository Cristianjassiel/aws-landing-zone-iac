output "bucket_arn" {
    value = aws_s3_bucket.remote_state.arn
    description = "ARN of the S3 bucket that stores the Terraform state."
  
}

output "bucket_name" {
    value = aws_s3_bucket.remote_state.id
    description = "Name of the S3 bucket that stores the Terraform state."
  
}