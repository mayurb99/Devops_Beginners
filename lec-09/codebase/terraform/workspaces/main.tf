# One bucket. The workspace is IN the name, so apply on staging is safe.
# terraform.workspace is "default" until you run: terraform workspace new staging

data "aws_caller_identity" "me" {}

locals {
  bucket = "${var.name_prefix}-ws-${terraform.workspace}-${data.aws_caller_identity.me.account_id}-${var.region}"
}

resource "aws_s3_bucket" "demo" {
  bucket        = local.bucket
  force_destroy = true # class only — empty the bucket on destroy

  tags = {
    Name = local.bucket
  }
}

resource "aws_s3_bucket_public_access_block" "demo" {
  bucket                  = aws_s3_bucket.demo.id
  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}
