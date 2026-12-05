# Lecture 9 — PLAN ONLY. Do not terraform apply this folder in class.
# This is the lecture 6 Fargate path as code: cluster, task definition, service.
# Apply would bill a Fargate task. Lecture 11 still uses the EC2 folder, not this.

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
}
