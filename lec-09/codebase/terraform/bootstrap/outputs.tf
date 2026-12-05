output "bucket" {
  description = "Paste into ec2/backend.tf"
  value       = aws_s3_bucket.state.bucket
}

output "dynamodb_table" {
  description = "Paste into ec2/backend.tf"
  value       = aws_dynamodb_table.lock.name
}

output "region" {
  value = var.region
}

output "backend_tf_hint" {
  description = "Copy these four values into ec2/backend.tf. They cannot go in terraform.tfvars."
  value       = <<-EOT
    bucket         = "${aws_s3_bucket.state.bucket}"
    key            = "lec09/ec2/terraform.tfstate"
    region         = "${var.region}"
    dynamodb_table = "${aws_dynamodb_table.lock.name}"
    encrypt        = true
  EOT
}
