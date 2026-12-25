terraform {
  required_version = ">=1.11"

  backend "s3" {
    bucket       = "cjha-landingzone-tfstate-28022008"
    key          = "environments/staging/terraform.tfstate"
    region       = "us-east-1"
    encrypt      = true
    use_lockfile = true
  }

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~>6.0"
    }
  }
}