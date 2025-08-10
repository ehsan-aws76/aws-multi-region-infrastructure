# ========== TOKYO SECURITY GROUPS ==========

# Create Security Group for EC2 in Tokyo
resource "aws_security_group" "tokyo_ec2" {
  provider = aws.tokyo
  name        = "tokyo-ec2-sg"
  description = "Security group for EC2 instance in Tokyo"
  vpc_id      = aws_vpc.tokyo.id

  ingress {
    description = "SSH from anywhere"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    description = "HTTP from anywhere"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "tokyo-ec2-sg"
  }
}

