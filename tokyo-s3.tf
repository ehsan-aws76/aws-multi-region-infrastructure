# ========== TOKYO S3 BUCKET ==========

# Generate random string for bucket name
resource "random_string" "bucket_suffix" {
  length  = 8
  special = false
  upper   = false
}

# Create S3 Bucket in Tokyo
resource "aws_s3_bucket" "tokyo_bucket" {
  provider = aws.tokyo
  bucket = "tokyo-ec2-bucket-${random_string.bucket_suffix.result}"

  tags = {
    Name = "tokyo-ec2-bucket"
  }
}

