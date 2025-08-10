# ========== US EAST (NORTHEAST) REGION INFRASTRUCTURE ==========

# Create VPC
resource "aws_vpc" "main" {
  provider = aws.us-east-1
  cidr_block           = "10.0.0.0/16"
  enable_dns_hostnames = true
  enable_dns_support   = true

  tags = {
    Name = "main-vpc"
  }
}

# Create Internet Gateway
resource "aws_internet_gateway" "main" {
  provider = aws.us-east-1
  vpc_id = aws_vpc.main.id

  tags = {
    Name = "main-igw"
  }
}

# Create Route Table for Public Subnets
resource "aws_route_table" "public" {
  provider = aws.us-east-1
  vpc_id = aws_vpc.main.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.main.id
  }

  tags = {
    Name = "public-rt"
  }
}

# Create Public Subnet 1
resource "aws_subnet" "public_1" {
  provider = aws.us-east-1
  vpc_id                  = aws_vpc.main.id
  cidr_block              = "10.0.1.0/24"
  availability_zone       = "us-east-1a"
  map_public_ip_on_launch = true

  tags = {
    Name = "public-subnet-1"
  }
}

# Create Public Subnet 2
resource "aws_subnet" "public_2" {
  provider = aws.us-east-1
  vpc_id                  = aws_vpc.main.id
  cidr_block              = "10.0.2.0/24"
  availability_zone       = "us-east-1b"
  map_public_ip_on_launch = true

  tags = {
    Name = "public-subnet-2"
  }
}

# Associate Route Table with Public Subnet 1
resource "aws_route_table_association" "public_1" {
  provider = aws.us-east-1
  subnet_id      = aws_subnet.public_1.id
  route_table_id = aws_route_table.public.id
}

# Associate Route Table with Public Subnet 2
resource "aws_route_table_association" "public_2" {
  provider = aws.us-east-1
  subnet_id      = aws_subnet.public_2.id
  route_table_id = aws_route_table.public.id
}

