# Lecture 9 — apply this folder.
# First apply uses local state (a file in this folder).
# Later the lab moves that file to S3. Do not add a backend block until that step.
#
# terraform { } here is NOT the AWS provider. It is Terraform talking about itself:
#   required_version  = which terraform binary
#   required_providers = which plugin, from where, which version range
# After init you also get .terraform.lock.hcl (exact plugin checksum). Do not git-ignore
# that in a team repo; this class .gitignore does, because CloudShell is throwaway.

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

  # Stamped on every taggable object unless the resource overwrites the key.
  default_tags {
    tags = {
      Lecture = "09"
      Stack   = "ec2"
    }
  }
}
