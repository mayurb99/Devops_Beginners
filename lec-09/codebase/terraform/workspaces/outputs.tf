output "workspace" {
  description = "Which workspace this apply used (default or staging)."
  value       = terraform.workspace
}

output "bucket" {
  description = "The one S3 bucket this workspace owns."
  value       = aws_s3_bucket.demo.bucket
}

output "where_state_lives" {
  description = "After backend.tf is in place, look in the STATE bucket (from bootstrap), not this demo bucket."
  value       = terraform.workspace == "default" ? "s3://…/lec09/workspaces/terraform.tfstate" : "s3://…/env:/${terraform.workspace}/lec09/workspaces/terraform.tfstate"
}
