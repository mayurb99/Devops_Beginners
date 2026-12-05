# Lecture 9 — PLAN ONLY. Do not terraform apply this folder in class.
# EKS control plane is billed while it exists (~0.10 USD/hour) even with zero Pods.
# You already created this with console clicks in lectures 7–8.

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
