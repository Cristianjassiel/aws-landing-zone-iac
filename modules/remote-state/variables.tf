variable "bucket_name" {
  description = "Name of the S3 bucket to store the Terraform state. IMPORTANT: This name must be globally unique across all of AWS."
  type        = string

  validation {
    condition     = length(var.bucket_name) >= 3 && length(var.bucket_name) <= 63
    error_message = "The bucket name must be between 3 and 63 characters long."
  }

  validation {
    condition     = can(regex("^[a-z0-9][a-z0-9-]*[a-z0-9]$", var.bucket_name))
    error_message = "The bucket name can only contain lowercase letters, numbers and hyphens, and cannot start or end with a hyphen."
  }
}

