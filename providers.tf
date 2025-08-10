# Configure the AWS Provider for US East (Northeast) with SSO
provider "aws" {
  region = "us-east-1"  # Northeast region
  alias  = "us-east-1"
  
  # SSO Configuration
  sso_account_id     = var.sso_account_id
  sso_region         = var.sso_region
  sso_role_name      = var.sso_role_name
  sso_start_url      = var.sso_start_url
}

# Configure the AWS Provider for Tokyo with SSO
provider "aws" {
  region = "ap-northeast-1"  # Tokyo region
  alias  = "tokyo"
  
  # SSO Configuration
  sso_account_id     = var.sso_account_id
  sso_region         = var.sso_region
  sso_role_name      = var.sso_role_name
  sso_start_url      = var.sso_start_url
}

# Configure the Random Provider
terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
    random = {
      source  = "hashicorp/random"
      version = "~> 3.0"
    }
  }
}
