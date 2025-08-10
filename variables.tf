# ========== AWS SSO VARIABLES ==========

variable "sso_start_url" {
  description = "AWS SSO start URL (e.g., https://your-portal.awsapps.com/start)"
  type        = string
  sensitive   = true
}

variable "sso_region" {
  description = "AWS SSO region (e.g., us-east-1)"
  type        = string
  default     = "us-east-1"
}

variable "sso_account_id" {
  description = "AWS account ID for SSO"
  type        = string
  sensitive   = true
}

variable "sso_role_name" {
  description = "AWS SSO role name to assume"
  type        = string
  default     = "PowerUserAccess"  # Common role name, adjust as needed
}


