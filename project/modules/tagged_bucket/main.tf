locals {
  bucket_name = "cc301-${var.env}-${lower(var.student_id)}-${var.purpose}"
  bucket_tags = {
    Unit        = "CC301"
    Environment = var.env
    Owner       = var.student_id
    ManagedBy   = "Terraform"
  }
  versioning_status = var.versioning ? "Enabled" : "Suspended"
}

resource "aws_s3_bucket" "this" {
  bucket = local.bucket_name

  lifecycle {
    prevent_destroy = true
  }

  tags = local.bucket_tags
}

resource "aws_s3_bucket_versioning" "this" {
  bucket = aws_s3_bucket.this.id

  versioning_configuration {
    status = local.versioning_status
  }
}

resource "aws_s3_bucket_public_access_block" "this" {
  bucket = aws_s3_bucket.this.id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}
