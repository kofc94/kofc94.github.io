terraform {
  required_version = ">= 1.10"

  required_providers {
    github = {
      source  = "integrations/github"
      version = "~> 6.0"
    }
  }

  # State lives in the shared lanternlounge-tfstate bucket, under a key
  # dedicated to this repository so it never collides with other configs.
  # Locking uses S3's native lockfile (OpenTofu 1.10+ / Terraform 1.10+),
  # so no DynamoDB table is required.
  backend "s3" {
    bucket       = "lanternlounge-tfstate"
    key          = "github/kofc94.github.io/terraform.tfstate"
    region       = "us-east-1"
    encrypt      = true
    use_lockfile = true
  }
}
