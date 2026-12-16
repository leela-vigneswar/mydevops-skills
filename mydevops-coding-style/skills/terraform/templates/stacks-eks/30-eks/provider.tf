terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.52.0"
    }
  }

  # remote state storage location
  backend "s3" {
    bucket         = "<TF_STATE_BUCKET>"
    key            = "roboshop-eks.tfstate"
    region         = "<AWS_REGION>"
    encrypt        = true
    use_lockfile   = true # Enables native S3 state locking (Terraform 1.10+)
  }
}

# Configure the AWS Provider
provider "aws" {
  region = "<AWS_REGION>"
}
