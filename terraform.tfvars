# ========== AWS SSO CONFIGURATION EXAMPLE ==========
# Copy this file to terraform.tfvars and fill in your actual values

# AWS SSO start URL (get this from your AWS SSO portal)
sso_start_url = "https://d-90663ee457.awsapps.com/start/#"

# AWS SSO region (usually us-east-1)
sso_region = "us-east-1"

# Your AWS account ID (12-digit number)
sso_account_id = "891377118945"

# AWS SSO role name (common roles: PowerUserAccess, AdministratorAccess, ReadOnlyAccess)
sso_role_name = "AdministratorAccess"
