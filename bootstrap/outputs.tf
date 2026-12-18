output "bucket_name" {
  value       = module.bucket_remote_state.bucket_name
  description = "Name of the S3 bucket that stores the Terraform state."
}