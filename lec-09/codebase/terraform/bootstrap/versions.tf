# LOCAL state on purpose. This bucket will later hold the EC2 stack's state.
# Apply this folder first. Destroy it last (after the EC2 stack is gone).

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
