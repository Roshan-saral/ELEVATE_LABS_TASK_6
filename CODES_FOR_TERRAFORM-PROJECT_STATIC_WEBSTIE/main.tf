provider "aws" {
  region = var.region
}

# 1️⃣ Create S3 bucket
resource "aws_s3_bucket" "rosh_web_bucket" {
  bucket = var.bucket_name
}

# 2️⃣ Add bucket ownership controls
resource "aws_s3_bucket_ownership_controls" "roshans_rules" {
  bucket = aws_s3_bucket.rosh_web_bucket.id

  rule {
    object_ownership = "BucketOwnerPreferred"
  }
}

# 3️⃣ Allow public access (disable blocking)
resource "aws_s3_bucket_public_access_block" "public_access" {
  bucket                  = aws_s3_bucket.rosh_web_bucket.id
  block_public_acls       = false
  block_public_policy     = false
  ignore_public_acls      = false
  restrict_public_buckets = false
}

# 4️⃣ Configure website hosting
resource "aws_s3_bucket_website_configuration" "rosh_web_config" {
  bucket = aws_s3_bucket.rosh_web_bucket.id

  index_document {
    suffix = "index.html"
  }

  error_document {
    key = "error.html"
  }
}

# 5️⃣ Set bucket policy to make website public
resource "aws_s3_bucket_policy" "public_access" {
  bucket = aws_s3_bucket.rosh_web_bucket.id
  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Sid       = "PublicReadGetObject"
        Effect    = "Allow"
        Principal = "*"
        Action    = ["s3:GetObject"]
        Resource  = ["${aws_s3_bucket.rosh_web_bucket.arn}/*"]
      }
    ]
  })
}

# 6️⃣ Upload website files
resource "aws_s3_object" "index" {
  bucket       = aws_s3_bucket.rosh_web_bucket.bucket
  key          = "index.html"
  source       = "index.html"
  content_type = "text/html"
  acl          = "public-read"
}

resource "aws_s3_object" "style" {
  bucket       = aws_s3_bucket.rosh_web_bucket.bucket
  key          = "styles.css"
  source       = "styles.css"
  content_type = "text/css"
  acl          = "public-read"
}

