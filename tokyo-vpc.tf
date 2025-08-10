# ========== TOKYO REGION INFRASTRUCTURE ==========

# Create VPC in Tokyo
resource "aws_vpc" "tokyo" {
  provider = aws.tokyo
  cidr_block           = "172.16.0.0/16"
  enable_dns_hostnames = true
  enable_dns_support   = true

  tags = {
    Name = "tokyo-vpc"
  }
}

# Create Internet Gateway for Tokyo VPC
resource "aws_internet_gateway" "tokyo" {
  provider = aws.tokyo
  vpc_id = aws_vpc.tokyo.id

  tags = {
    Name = "tokyo-igw"
  }
}

# Create Route Table for Tokyo Public Subnets
resource "aws_route_table" "tokyo_public" {
  provider = aws.tokyo
  vpc_id = aws_vpc.tokyo.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.tokyo.id
  }

  tags = {
    Name = "tokyo-public-rt"
  }
}

# Create Public Subnet in Tokyo
resource "aws_subnet" "tokyo_public" {
  provider = aws.tokyo
  vpc_id                  = aws_vpc.tokyo.id
  cidr_block              = "172.16.1.0/24"
  availability_zone       = "ap-northeast-1a"
  map_public_ip_on_launch = true

  tags = {
    Name = "tokyo-public-subnet"
  }
}

# Associate Route Table with Tokyo Public Subnet
resource "aws_route_table_association" "tokyo_public" {
  provider = aws.tokyo
  subnet_id      = aws_subnet.tokyo_public.id
  route_table_id = aws_route_table.tokyo_public.id
}

