# Multi-Region AWS Infrastructure with Terraform

This Terraform project creates a multi-region AWS infrastructure with VPCs, EC2 instances, and S3 buckets using AWS SSO authentication.

## 📁 Project Structure

```
├── providers.tf          # AWS providers configuration for multiple regions with SSO
├── variables.tf          # SSO configuration variables
├── terraform.tfvars.example  # Example SSO configuration
├── us-east-vpc.tf        # US East (Northeast) VPC and networking
├── tokyo-vpc.tf          # Tokyo VPC and networking
├── tokyo-security.tf     # Tokyo security groups
├── tokyo-s3.tf           # Tokyo S3 bucket
├── tokyo-iam.tf          # Tokyo IAM roles and policies
├── tokyo-ec2.tf          # Tokyo EC2 instance
├── outputs.tf            # All outputs from both regions
└── README.md             # This file
```

## 🔐 AWS SSO Setup

### Prerequisites
1. **AWS SSO Configured**: Your organization must have AWS SSO enabled
2. **AWS CLI Installed**: Version 2.x or later
3. **SSO Access**: You need access to the AWS SSO portal

### Configuration Steps

1. **Get Your SSO Details**:
   - **SSO Start URL**: `https://your-portal.awsapps.com/start` (from your SSO portal)
   - **SSO Region**: Usually `us-east-1`
   - **Account ID**: Your 12-digit AWS account ID
   - **Role Name**: Common roles are `PowerUserAccess`, `AdministratorAccess`, `ReadOnlyAccess`

2. **Create terraform.tfvars**:
   ```bash
   cp terraform.tfvars.example terraform.tfvars
   ```

3. **Edit terraform.tfvars** with your actual values:
   ```hcl
   sso_start_url = "https://your-portal.awsapps.com/start"
   sso_region = "us-east-1"
   sso_account_id = "123456789012"
   sso_role_name = "PowerUserAccess"
   ```

4. **Configure AWS CLI for SSO**:
   ```bash
   aws configure sso
   ```
   
   When prompted:
   - **SSO start URL**: Your SSO portal URL
   - **SSO region**: Your SSO region (usually us-east-1)
   - **Account ID**: Your AWS account ID
   - **Role name**: Your SSO role name

5. **Login to SSO**:
   ```bash
   aws sso login
   ```

## 🎯 Infrastructure Overview

### US East (Northeast) Region
- **VPC**: `10.0.0.0/16` CIDR block
- **Internet Gateway**: For internet connectivity
- **Public Subnets**: 2 subnets in different AZs (`10.0.1.0/24`, `10.0.2.0/24`)
- **Route Tables**: Configured for public internet access

### Tokyo Region
- **VPC**: `172.16.0.0/16` CIDR block
- **Internet Gateway**: For internet connectivity
- **Public Subnet**: 1 subnet in `ap-northeast-1a` (`172.16.1.0/24`)
- **EC2 Instance**: t3.micro with Amazon Linux 2023
- **S3 Bucket**: Attached to EC2 with full access permissions
- **Security Group**: Allows SSH (22) and HTTP (80) access
- **IAM Role**: EC2 can access S3 bucket programmatically

## 🚀 Getting Started

1. **Configure SSO** (see above)

2. **Initialize Terraform**:
   ```bash
   terraform init
   ```

3. **Review the plan**:
   ```bash
   terraform plan
   ```

4. **Apply the configuration**:
   ```bash
   terraform apply
   ```

5. **View outputs**:
   ```bash
   terraform output
   ```

## 📊 Key Outputs

- **US East VPC ID**: `us_east_vpc_id`
- **US East Subnet IDs**: `us_east_public_subnet_1_id`, `us_east_public_subnet_2_id`
- **Tokyo VPC ID**: `tokyo_vpc_id`
- **Tokyo EC2 Public IP**: `tokyo_ec2_public_ip`
- **Tokyo S3 Bucket**: `tokyo_s3_bucket_name`

## 🔒 Security Features

- **AWS SSO**: Secure authentication with your organization's SSO
- **Security Groups**: Properly configured for EC2 access
- **IAM Roles**: Least privilege access for S3
- **Network Isolation**: Separate VPCs for each region
- **Public Access**: Only necessary ports exposed

## 🗺️ Region Mapping

- **US East**: `us-east-1` (Northeast)
- **Tokyo**: `ap-northeast-1` (Asia Pacific)

## 🧹 Cleanup

To destroy all resources:
```bash
terraform destroy
```

## 📝 Notes

- **SSO Authentication**: All AWS operations use SSO for secure access
- **Role Permissions**: Ensure your SSO role has necessary permissions for: VPC, EC2, S3, IAM
- **Session Management**: SSO sessions may expire - use `aws sso login` to refresh
- **Cross-Region**: Both regions use the same SSO configuration
- **S3 Bucket**: Includes random suffix to avoid conflicts
- **EC2 Instance**: Automatically installs AWS CLI on startup
- **Resource Tagging**: All resources properly tagged for identification

## 🔧 Troubleshooting

### SSO Issues
- **Session Expired**: Run `aws sso login`
- **Permission Denied**: Check your SSO role permissions
- **Invalid URL**: Verify your SSO start URL in terraform.tfvars

### Common Commands
```bash
# Check SSO status
aws sts get-caller-identity

# List available accounts (if multiple)
aws sso list-accounts

# Login to SSO
aws sso login

# Configure SSO profile
aws configure sso
```
