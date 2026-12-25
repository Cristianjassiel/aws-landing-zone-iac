data "aws_s3_bucket" "state" {
  bucket = "cjha-landingzone-tfstate-28022008"
}

module "iam_baseline" {
  source           = "../modules/iam-baseline"
  state_bucket_arn = data.aws_s3_bucket.state.arn
}