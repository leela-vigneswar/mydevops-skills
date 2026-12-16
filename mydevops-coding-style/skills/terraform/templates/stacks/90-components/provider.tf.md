# Template: stacks/90-components/provider.tf

Example file to imitate. It is reference text and the plugin does not run it.

```
terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.48.0"
    }
  }

  # remote state storage location
  backend "s3" {
    bucket         = "<TF_STATE_BUCKET>"
    key            = "roboshop-components.tfstate"
    region         = "<AWS_REGION>"
    encrypt        = true
    use_lockfile   = true # Enables native S3 state locking (Terraform 1.10+)
  }
}

# Configure the AWS Provider
provider "aws" {
  region = "<AWS_REGION>"
}
```
