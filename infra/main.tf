# Demo customer project: one private S3 bucket, tagged for the deal O16641278.
terraform {
  required_version = ">= 1.10"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
  # The bucket name is passed to `terraform init` by the workflows.
  backend "s3" {
    key          = "launchproof-demo/terraform.tfstate"
    region       = "us-east-1"
    use_lockfile = true
  }
}

provider "aws" {
  region = "us-east-1"

  default_tags {
    tags = {
      owner        = "data-team"
      "aws-apn-id" = "ra-s6iet75aw7db2"
      project      = "example"
    }
  }
}

resource "aws_s3_bucket" "data" {
  bucket_prefix = "launchproof-demo-"
}

resource "aws_s3_bucket_public_access_block" "data" {
  bucket                  = aws_s3_bucket.data.id
  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}
