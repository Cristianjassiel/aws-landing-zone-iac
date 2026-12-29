variable "state_bucket_arn" {
  type        = string
  description = "ARN of the S3 bucket that stores the Terraform state."
}

variable "github_repo" {
  type        = string
  description = "GitHub repository as OWNER@OWNER_ID/REPO@REPO_ID."

}