data "aws_iam_policy_document" "policy_gha_plan_state" {

  statement {
    sid     = "AllowS3ListStateBucket"
    effect  = "Allow"
    actions = ["s3:ListBucket"]

    resources = [var.state_bucket_arn]
  }

  statement {
    sid     = "AllowS3ReadStateFile"
    effect  = "Allow"
    actions = ["s3:GetObject"]

    resources = ["${var.state_bucket_arn}/environments/*.tfstate"]
  }

  statement {
    sid    = "AllowS3ManageLockFile"
    effect = "Allow"
    actions = [
      "s3:GetObject",
      "s3:PutObject",
      "s3:DeleteObject"
    ]
    resources = ["${var.state_bucket_arn}/environments/*.tflock"]
  }
}