resource "aws_s3_bucket" "blog_assets" {
  bucket_prefix = "${var.project_name}-assets-"
  force_destroy = true # For testing purposes

  tags = {
    Name = "${var.project_name}-assets"
  }
}

resource "aws_s3_bucket_public_access_block" "blog_assets" {
  bucket = aws_s3_bucket.blog_assets.id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}
