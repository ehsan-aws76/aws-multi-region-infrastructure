# ========== TOKYO IAM ROLES AND POLICIES ==========

# Create IAM role for EC2 to access S3
resource "aws_iam_role" "ec2_s3_role" {
  provider = aws.tokyo
  name = "EC2S3AccessRole"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = "sts:AssumeRole"
        Effect = "Allow"
        Principal = {
          Service = "ec2.amazonaws.com"
        }
      }
    ]
  })
}

# Create IAM policy for S3 access
resource "aws_iam_policy" "s3_access_policy" {
  provider = aws.tokyo
  name        = "S3AccessPolicy"
  description = "Policy to allow EC2 to access S3 bucket"

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect = "Allow"
        Action = [
          "s3:GetObject",
          "s3:PutObject",
          "s3:DeleteObject",
          "s3:ListBucket"
        ]
        Resource = [
          aws_s3_bucket.tokyo_bucket.arn,
          "${aws_s3_bucket.tokyo_bucket.arn}/*"
        ]
      }
    ]
  })
}

# Attach policy to role
resource "aws_iam_role_policy_attachment" "ec2_s3_policy" {
  provider = aws.tokyo
  role       = aws_iam_role.ec2_s3_role.name
  policy_arn = aws_iam_policy.s3_access_policy.arn
}

# Create IAM instance profile
resource "aws_iam_instance_profile" "ec2_profile" {
  provider = aws.tokyo
  name = "EC2S3InstanceProfile"
  role = aws_iam_role.ec2_s3_role.name
}

