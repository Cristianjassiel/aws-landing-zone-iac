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

resource "aws_iam_role_policy" "gha_plan_state" {
  name   = "policy_gha_plan_state"
  role   = aws_iam_role.gha_plan.id
  policy = data.aws_iam_policy_document.policy_gha_plan_state.json
}

resource "aws_iam_role_policy_attachment" "gha_plan" {
  role       = aws_iam_role.gha_plan.name
  policy_arn = "arn:aws:iam::aws:policy/SecurityAudit"
}