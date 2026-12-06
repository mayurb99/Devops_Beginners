# Tiny workspace demo. One S3 bucket. The name includes terraform.workspace
# so default and staging do not collide (unlike the IAM role in terraform/ec2).

terraform {
  required_version = ">= 1.5.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = var.region

  default_tags {
    tags = {
      Lecture   = "09"
      Stack     = "workspaces"
      Workspace = terraform.workspace
    }
  }
}
